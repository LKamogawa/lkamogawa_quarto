# lkamogawa.com

Leonardo Kamogawa's personal website and blog, https://lkamogawa.com, made with [Quarto](https://quarto.org). `README.md` has Leonardo's steps for setup, work, publishing and maintenance: update it when one changes.

## Who does what

- **Leonardo writes the texts**: pages, posts, titles, descriptions, menu labels. Don't write, rewrite or proofread them unless asked. Report problems, and ask when a change needs new text.
- **Claude works on the design and the backend**, and **writes the alt texts**. In `.qmd` files, that means YAML options, layout divs and `fig-alt`.

## Branches and publishing

- `dev` (work) → `preview-main` (test site) → `main` (live site). Commands in `README.md`. If a pull request or a merge is used, bring its merge commit back into `dev`. Don't commit directly to `preview-main` or `main`.
- Cloudflare Pages serves the committed `_site/`. **A change isn't published until the site is rendered and `_site/` is committed.** Never ignore `_site/` in Git or edit it by hand.
- There's no automatic check for an outdated `_site/`, by Leonardo's choice. Say so if it looks behind.
- Commit, push or publish only when asked. Commit prefixes: `feat:`, `fix:`, `style:`, `build:`, `refactor:`, `update:`.

## Rendering and checking

- Run a full `quarto render` (no file name) after every fixed issue and before committing `_site/`. Otherwise ask first.
- `quarto preview` (port 4815) also writes to `_site/`, shows drafts as published and leaves old search entries. Stop it and render before committing.
- `blog/` has `freeze: auto`: R code runs again only when the post's own file changes. After changing `_brand.yml` colours, `.Rprofile` or a data file, render each post with plots alone, then the whole site. Commit `_freeze/` too.
- A render that passes doesn't prove a change shows up: look for it in the generated HTML or CSS. Tell Leonardo what to look at, on desktop and phone, in both themes. Use the cheat sheet for styles.

## Versions

- Quarto is fixed by `quarto-required` in `_quarto.yml`, R and its packages by `renv.lock`. Don't update them unless asked. Steps in `README.md`.
- Leonardo wants as little custom code as possible, so that updates don't break the site. Use what Quarto offers first. If you add a custom part, it must be removable on its own: add it to "If an update breaks something" in `README.md`.
- Project scripts are in R: Quarto 1.13 changes how it runs TypeScript.
- Home and Blog have `html-math-method: plain`: remove it if they get maths.
- `renv` is active in this folder: a package a post needs must be installed with `renv::install()` and saved with `renv::snapshot()`.
- One `renv.lock` for the whole site, by Leonardo's choice. After an update, don't render old posts on their own: that runs their code with the new versions. Fix for a broken one in `README.md`.
- `.Rprofile` doesn't load the personal `~/.Rprofile`, so every computer gives the same result.

## Where things are

| What | File |
| --- | --- |
| Settings, navbar, footer, default page options | `_quarto.yml` |
| Values for `{{< var name >}}`, in page text only (not in YAML links) | `_variables.yml` |
| Colours and font files, defined only here | `_brand.yml` |
| How both themes use them | `resources/styles/styles.scss` |
| Code highlighting, dark theme (light: Quarto's `arrow`) | `resources/styles/flexoki-dark.theme` |
| Home page only | `resources/styles/homepage.css` |
| Activates `renv`; draws R plots and `reactable` tables with the site's colours | `.Rprofile` |
| Switches ggplot2 plots between light and dark | `resources/js/r-plots.html` |
| Look of `echarts4r` charts | `resources/js/echarts-theme.html` |
| Defaults for posts | `blog/_metadata.yml` |
| Cheat sheet, to test styles and as a reference for posts | `blog/cheat-sheet/` |
| Writes `date-modified` in changed posts, before a full render | `resources/scripts/modified-dates.R` |
| Axiom and Assumption, which Quarto doesn't have | `resources/lua/math-types.lua` |
| Reading time of posts, and the title block that shows it | `resources/lua/reading-time.lua`, `resources/templates/title-metadata.html` |
| Logo and favicon | `resources/img/kamogawa_hanko.svg` |
| Business card (2080 px wide) and social preview (1200 px) | `resources/img/business-card.png`, `social-preview.png`. Export both when the card changes. 4096 px original: `git show 15d292d:resources/img/opengraph.png` |
| `embedio`, for audio, PDF and webpages. No slides | `_extensions/coatless-quarto/embedio/` |

## Theme

- Prefer, in this order: Quarto options, SCSS variables, rules in `styles.scss`.
- Based on `cosmo`. `theme` in `_quarto.yml` needs a `light` and a `dark` list, with `brand` last in each, so `styles.scss` can use `$brand-<name>`. The site follows the visitor's device and has a switch.
- `styles.scss` is compiled once per theme. Choose with `if($dark-mode, <dark>, <light>)`; `null` keeps Quarto's own value. Don't name a variable `$dark`: Bootstrap uses it.
- CSS files use `var(--site-<name>)`, which changes with the theme; `var(--brand-<name>)` doesn't.
- The light colours are Leonardo's design choice, based on Flexoki: don't change them unless asked. The dark ones (`dark-<name>`) are official Flexoki values. The Home background is an SVG, once per theme, with colours typed by hand.
- Don't set `primary` in `_brand.yml` without checking: Quarto's blue elements depend on it.
- ggplot2 plots: `.Rprofile` draws each one twice, `<name>-light.png` and `<name>-dark.png`. The page has only the light one, so numbers, captions and feeds stay normal, and `r-plots.html` swaps the file. Don't use Quarto's `renderings` option: it breaks cross-references to labelled plots. It needs ggplot2 4.0 or later, and `png` for the image widths. Data series keep ggplot2's colours. Only the light version for base R plots, `print(plot)` and formats other than PNG.
- `reactable` is the package for interactive tables. `.Rprofile` sets its default theme with `var(--site-<name>)` colours, so it follows the light/dark switch. A table with its own `theme` loses it.
- `echarts4r` is the package for charts. `echarts-theme.html`, included in every post, gives them the site's fonts and the `chart-<n>` and `dark-chart-<n>` colours, and follows the light/dark switch. Charts with their own `e_theme()` keep it. It also puts a picture of the chart in the hover cards of cross-references, which can't copy a canvas. The order of the colours was checked for colour-blind readers: check it again if one changes.
- Fonts: Cooper Hewitt for headings and interface (weights 100, normal and bold only; `h6` uses 100), Charter for text, mononoki for code.
- `$code-annotation-higlight-bg` and `-color` are Quarto's own spelling.

## Pages

- **Home**: no navbar, full width, a grid listing styled as two buttons.
- **About**: `trestles` template, with its content in the `#hero-heading` div.
- **Blog**: listing of `blog/*/*.qmd`, with RSS feeds for all posts (`index.xml`) and for category `R` (`index-r.xml`). Renaming that category breaks a feed.
- **License**: credits fonts, palette, logo and patterns. Tell Leonardo if one changes.
- Home and About hide their title block with `hide-title`; screen readers still get it.
- Quarto shows `description` under the title. Blog and License hide it with `hide-description`, so only search engines and link previews get it. `description-meta` doesn't reach link previews.
- The 404 cat, the Quarto logo and the licence icons load from their original URLs, by Leonardo's choice.
- **Addresses are permanent.** Don't rename or move a page, post folder or CV without asking. If a page moves, add the old address to its `aliases`, and never remove one.
- Quarto publishes `.md` files, except `README.md`, `CLAUDE.md` and names starting with `_` or `.`: start any other notes file with `_`.

## Posts

- One folder each: `blog/<name>/index.qmd`. Drafts by default; `draft: false` publishes. Drafts are `unlinked`, by Leonardo's choice: not listed, but reachable by URL. That includes the cheat sheet.
- Mermaid diagrams: `fig-alt` doesn't reach screen readers. Write the alt text in the diagram, as `accDescr: ...`. They load only in pages that have one.
- Custom cross-references (`_quarto.yml`): `vid` (Video), `aud` (Audio), `quo` (Quote), `doc` (Document), and `web` (Website), with the caption as the last paragraph. Maths types are Quarto's own, with the name as a `##` heading, except `axm` (Axiom) and `asm` (Assumption): `math-types.lua` adds them with the same look, because Quarto's custom types only look like figures. They work inside one page only. Citations use Quarto's default style, Chicago author-date. A post with citations has its own `references.bib` in its folder. To label a code block with annotations, put the block, its notes and the caption in a `#lst-` div: a label on the block itself removes the annotations.
- Hover texts are `title` attributes: `![](file.png "Text")`, `{title="Text"}` on divs, spans and code, `#| title:` in R chunks, `accTitle:` in Mermaid diagrams. Callouts, equations and figures side by side need a div around them. They're extras: they don't show on phones, so never put needed information there.
- `date-modified` isn't a commit hook because `_site/` is rendered before the commit. For technical changes to posts, render with `KEEP_DATES=1`.
- `title-metadata.html` is a copy of Quarto's file with the reading time added: compare it with the new one after a Quarto update.
- Giscus comments are on by default. Other pages turn off `comments` and `repo-actions`.
- The Quarto skills come from the `quarto@posit-dev-skills` plugin (install commands in `README.md`). This file wins over them.
