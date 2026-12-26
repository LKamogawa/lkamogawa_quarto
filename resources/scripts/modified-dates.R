# Runs before every full render (`pre-render` in _quarto.yml). Writes today's
# date in `date-modified` of each post changed since the last commit.
#
# It isn't a commit hook because _site/ is rendered before the commit: the
# page would keep the old date.
#
# Left alone: posts not committed yet, posts published today or later, and
# changes undone. For technical changes: KEEP_DATES=1 quarto render
#
# Only base R, so that updates of Quarto or packages don't affect it

full_render <- Sys.getenv("QUARTO_PROJECT_RENDER_ALL") == "1"
if (!full_render || Sys.getenv("KEEP_DATES") != "") quit(save = "no")

git <- function(...) {
  out <- suppressWarnings(
    system2("git", shQuote(c(...)), stdout = TRUE, stderr = FALSE)
  )
  if (is.null(attr(out, "status"))) enc2utf8(out) else NULL
}

# Lines of a post, with another `date-modified` or without one
set_date <- function(lines, date = NULL) {
  end <- which(lines == "---")[2] # end of the frontmatter
  if (is.na(end)) return(lines)
  top <- lines[seq_len(end - 1)]
  top <- top[!startsWith(top, "date-modified:")]
  c(top, if (!is.null(date)) paste("date-modified:", date), lines[end:length(lines)])
}

today <- format(Sys.Date())

for (file in Sys.glob("blog/*/index.qmd")) {
  committed <- git("show", paste0("HEAD:./", file))
  if (is.null(committed)) next

  text <- readLines(file, encoding = "UTF-8", warn = FALSE)
  others <- git("status", "--porcelain", "--", dirname(file), paste0(":(exclude)", file))
  changed <- !identical(set_date(text), set_date(committed)) || length(others) > 0

  published <- grep("^date:", text, value = TRUE)[1]
  published <- regmatches(published, regexpr("\\d{4}-\\d{2}-\\d{2}", published))

  result <- if (!changed) {
    committed
  } else if (length(published) == 1 && !is.na(published) && published >= today) {
    set_date(text)
  } else {
    set_date(text, today)
  }

  if (!identical(result, text)) {
    writeLines(result, file, useBytes = TRUE)
    message(file, ": date-modified updated")
  }
}
