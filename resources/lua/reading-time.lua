-- Reading time of a post, shown by resources/templates/title-metadata.html.
-- Same calculation as Quarto's `reading-time` in the list of posts: the words
-- of the source file, 200 per minute
function Pandoc(doc)
  if doc.meta.listing then return nil end -- the Blog page

  local file = io.open(quarto.doc.input_file, "r")
  if not file then return nil end
  local text = file:read("a"):gsub("^%-%-%-\n.-\n%-%-%-\n", "")
  file:close()

  local _, spaces = text:gsub(" ", "")
  doc.meta["reading-time"] = math.ceil((spaces + 1) / 200) .. " min"
  return doc
end
