-- Maths types that Quarto doesn't have, written and shown like its theorems:
--
--   ::: {#axm-name}
--   ## Title
--   Text
--   :::
--
-- `@axm-name` is the cross-reference, inside the same page
local types = { axm = "Axiom", asm = "Assumption" }

local count, labels = {}, {}

local function number(div)
  local key = div.identifier:match("^(%l+)%-")
  if not types[key] then return nil end

  count[key] = (count[key] or 0) + 1
  local label = types[key] .. "\u{a0}" .. count[key]
  labels[div.identifier] = label

  local heading = pandoc.Inlines(types[key] .. " " .. count[key])
  if div.content[1] and div.content[1].t == "Header" then
    heading:insert(pandoc.Space())
    heading:insert(pandoc.Str("("))
    heading:extend(div.content:remove(1).content)
    heading:insert(pandoc.Str(")"))
  end
  local title = pandoc.Span(pandoc.Strong(heading), { class = "theorem-title" })

  local first = div.content[1]
  if first and first.t == "Para" then
    first.content:insert(1, pandoc.Space())
    first.content:insert(1, title)
  else
    div.content:insert(1, pandoc.Para({ title }))
  end
  div.classes:extend({ "theorem", types[key]:lower() })
  return div
end

local function link(cite)
  local links = pandoc.Inlines({})
  for _, citation in ipairs(cite.citations) do
    if not types[citation.id:match("^(%l+)%-")] then return nil end
    local label = labels[citation.id]
    if not label then
      quarto.log.warning("No axiom or assumption called @" .. citation.id)
      return nil
    end
    if #links > 0 then links:extend({ pandoc.Str(","), pandoc.Space() }) end
    links:insert(pandoc.Link(label, "#" .. citation.id, "", { class = "quarto-xref" }))
  end
  return links
end

return { { Div = number }, { Cite = link } }
