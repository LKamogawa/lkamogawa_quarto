# R reads this file when it starts in this folder, also when Quarto runs the
# code of a post. The personal ~/.Rprofile isn't used here, so that every
# computer gives the same result.

# Use the package versions of renv.lock
source("renv/activate.R")

# Give plots the colours of _brand.yml

local({
  if (file.exists("_brand.yml") && requireNamespace("yaml", quietly = TRUE)) {
    palette <- yaml::read_yaml("_brand.yml")$color$palette

    # ggplot2 (4.0 or later)
    plot_theme <- function(mode) {
      prefix <- if (mode == "dark") "dark-" else ""
      colour <- function(name) palette[[paste0(prefix, name)]]
      ggplot2::theme_gray(
        ink = colour("ink"), paper = colour("paper"), accent = colour("red")
      )
    }
    setHook(packageEvent("ggplot2", "onLoad"), function(...) {
      if (utils::packageVersion("ggplot2") >= "4.0.0") {
        ggplot2::theme_set(plot_theme("light"))
      }
    })

    # reactable tables: these CSS colours change with the theme of the page
    setHook(packageEvent("reactable", "onLoad"), function(...) {
      field <- list(
        color = "var(--site-ink)", backgroundColor = "var(--site-paper)",
        borderColor = "var(--site-line)"
      )
      options(reactable.theme = reactable::reactableTheme(
        color = "var(--site-ink)",
        backgroundColor = "transparent",
        borderColor = "var(--site-line)",
        stripedColor = "var(--site-stripe)",
        highlightColor = "var(--site-highlight)",
        inputStyle = field,
        selectStyle = field,
        paginationStyle = list(color = "var(--site-muted)"),
        pageButtonHoverStyle = list(backgroundColor = "var(--site-highlight)"),
        pageButtonActiveStyle = list(backgroundColor = "var(--site-highlight)"),
        pageButtonCurrentStyle = list(color = "var(--site-red)")
      ))
    })

    setHook(packageEvent("knitr", "onLoad"), function(...) {
      # Base R plots, in posts
      knitr::opts_chunk$set(dev.args = list(bg = palette$paper))

      # ggplot2 plots, in posts: one picture per theme. The page gets the light
      # one, and resources/js/r-plots.html switches it to the dark one
      requireNamespace("png", quietly = TRUE) # knitr reads their width with it
      last <- list(chunk = "", number = 0)
      print_plot <- function(x, options, ...) {
        special <- !identical(options$dev, "png") ||
          options$fig.show %in% c("hide", "animate") ||
          utils::packageVersion("ggplot2") < "4.0.0"
        if (special) { # light version only
          print(x)
          return(invisible())
        }
        same_chunk <- identical(last$chunk, options$label)
        last <<- list(chunk = options$label, number = if (same_chunk) last$number + 1 else 1)

        draw <- function(mode) {
          default <- ggplot2::theme_set(plot_theme(mode))
          on.exit(ggplot2::theme_set(default))
          file <- paste0(knitr::fig_path("", options, last$number), "-", mode, ".png")
          dir.create(dirname(file), recursive = TRUE, showWarnings = FALSE)
          grDevices::png(
            file, options$fig.width, options$fig.height, "in", res = options$dpi
          )
          on.exit(grDevices::dev.off(), add = TRUE)
          print(x)
          file
        }
        suppressWarnings(suppressMessages(draw("dark"))) # the light one shows them
        structure(draw("light"), class = c("knit_image_paths", "knit_asis"))
      }
      registerS3method("knit_print", "ggplot", print_plot, asNamespace("knitr"))
    })
  }
})
