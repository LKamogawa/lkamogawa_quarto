# lkamogawa.com

Leonardo Kamogawa's personal website and professional blog, https://lkamogawa.com. A [Quarto](https://quarto.org) website.

## Who does what

- **Leonardo writes every text visible to users**: pages, posts, titles, descriptions, menu labels, alt text. Don't write, rewrite or proofread them unless asked. If you notice a problem (broken link, wrong frontmatter), report it.
- **Claude Code works on the design and the backend**: configuration, layout, styles, fonts, extensions, publishing.
- `.qmd` files mix both: their YAML options and layout divs are site work, their prose and text fields are Leonardo's. If a change needs new text, ask for it.

## Branches and publishing

- `dev`: development. `preview-main`: test deployment. `main`: the live site. 
- Order: `git push origin dev:preview-main`, check the deployment, then `git push origin origin/preview-main:main`. A pull request or a merge is fine too, but bring its merge commit back into `dev`. Don't commit directly to `preview-main` or `main`.
- The site is hosted on Cloudflare Pages, which serves the committed `_site/` folder. **A source change isn't published until the site is rendered and `_site/` is committed.** Never add `_site/` to `.gitignore`, and never edit it by hand.
- Commit, push or publish only when asked.
- Commit messages so far: `feat:`, `build:`, `refactor:`, `update:`.

## Customisation

### Where things are

| What | File |
| --- | --- |
| Site settings, navbar, footer, default page options | `_quarto.yml` |
| Reusable values, used with `{{< var name >}}` in page text (doesn't work in YAML links) | `_variables.yml` |
| Colours and font files, the only place to define them | `_brand.yml` |
| How the light and dark themes use them: page, code, titles, links | `resources/styles/styles.scss` |
| Code highlighting in the dark theme (the light one is Quarto's `arrow`) | `resources/styles/flexoki-dark.theme` |
| Colours of R plots, read from `_brand.yml` | `.Rprofile` |
| Home page only: background, card, buttons | `resources/styles/homepage.css` |
| Defaults for every post | `blog/_metadata.yml` |
| Page to test styles, with the files it embeds | `blog/00-theme_page/` |
| Logo and favicon | `resources/img/kamogawa_hanko.svg` |
| Business card on the home page; social preview | `resources/img/business-card.png` (2080 px wide); `resources/img/social-preview.png` (1200 px wide). When the card changes, export both again. The 4096 px original is in the Git history (`git show 15d292d:resources/img/opengraph.png`) |
| `embedio` extension: embeds audio, PDF and webpages (slides too, but Leonardo won't use them) | `_extensions/coatless-quarto/embedio/`, examples in the theme page |
| Known problems, to be reviewed | `_todo.md` |
| Claude Code plugin with Posit's Quarto skills | `.claude/settings.json` |

### Theme

- Built on Quarto's `cosmo`, with a light and a dark theme. The site follows the visitor's device, and a switch in the navbar (floating on Home) changes it. In `_quarto.yml`, `theme` needs both `light` and `dark` lists, with `brand` last in each, so `styles.scss` can use `$brand-<name>`.
- Quarto compiles `styles.scss` once per theme. Choose a colour with `if($dark-mode, <dark>, <light>)`; `null` as the light value keeps Quarto's own. Don't name a variable `$dark`: Bootstrap uses it.
- In `styles.scss`, variables go in the `scss:defaults` part, rules in `scss:rules`. CSS files use `var(--site-<name>)`, which changes with the theme; `var(--brand-<name>)` doesn't.
- Light colours, based on Flexoki, are Leonardo's design choice: don't change them unless asked. `paper` for page, navbar and footer; `ink` for text; `red` for page titles and links; `teal` and `cyan` for code and the home background; `sand` for the home buttons on hover.
- Dark colours are the `dark-<name>` ones, all official Flexoki values. The home background is an SVG in `homepage.css`, once per theme, that can't read the colours: change them by hand.
- Don't set `primary` in `_brand.yml` without checking: Quarto's blue elements, such as note callouts and buttons, depend on it.
- R plots: `.Rprofile` sets the background, text and grid of ggplot2 (4.0 or later) and the background of base R plots. They're images with the light colours, in both themes. The colours of the data series are ggplot2's own.
- Fonts are self-hosted: Cooper Hewitt (sans-serif) for headings and interface, Charter (serif) for the main content, mononoki for code. Cooper Hewitt has weights 100, normal and bold only (bold is the Semibold file); `h6` uses 100.
- `license/index.qmd` credits the fonts, palette, logo and patterns. If one changes, tell Leonardo that the page needs an update.

### Pages

- **Home**: no navbar, full width, a repeating SVG pattern embedded in the CSS, the business card image, and a two-item grid listing (About, Blog) styled as pill buttons.
- **About**: `trestles` template with photo, links and both CVs. Its content is in the `#hero-heading` div.
- **Blog**: a listing of `blog/*/*.qmd` with filter, sorting and categories, and two RSS feeds: all posts (`index.xml`) and category `R` (`index-r.xml`). The navbar links to both, so renaming that category breaks a feed.
- **404**: `404.qmd`, with a cat.
- The cat, the Quarto logo and the licence icons load from their original URLs. That's Leonardo's choice: don't replace them with local copies.
- About and License moved from `about/about` and `license/license`. The `aliases` in their frontmatter redirect the old addresses; keep them.
- Addresses are permanent. Don't rename or move a page, a post folder or a CV without asking, and add the old address to its `aliases` if it moves. `canonical-url: true` in `_quarto.yml` gives each page its official address.

### Posts

- One folder per post: `blog/<name>/index.qmd`.
- Posts are drafts by default (`draft: true` in `blog/_metadata.yml`). To publish one, set `draft: false` in its own frontmatter. Drafts are `unlinked`: left out of the listing, but rendered and reachable by URL.
- Defaults from `_quarto.yml`: table of contents on the left, folded code, `echo: false` and `warning: false`, code annotations on select, references in the margin, lightbox for images.
- Custom cross-references: `vid` (Video) and `quo` (Quote).
- Giscus comments are on by default. Pages that aren't posts turn off `comments` and `repo-actions`.

## Read this before changing something

- Prefer, in this order: Quarto options, SCSS variables, rules in `styles.scss`. Use `homepage.css` only for the home page.
- Quarto publishes `.md` files as pages. `README.md`, `CLAUDE.md` and names starting with `_` or `.` are skipped, so start the name of any other notes file with `_`.
- `$code-annotation-higlight-bg` and `$code-annotation-higlight-color` look misspelled, but are actuals Quarto's own names.
- `blog/` has `freeze: auto`: a full render runs a post's R code again only when the post's own file changed, and otherwise reuses the results in `_freeze/`. After changing the colours in `_brand.yml`, `.Rprofile` or a data file, render each post with plots alone (`quarto render blog/<name>/index.qmd`), then do the full render. Commit `_freeze/` too.
- The Quarto skills come from the `quarto@posit-dev-skills` plugin. If they're missing on a new device, run `claude plugin marketplace add posit-dev/skills --scope project` and `claude plugin install quarto@posit-dev-skills --scope project`. This file wins over the skills, for example on who writes alt text.

## Checking a change

- Leonardo previews with `quarto preview` (port 4815). Say what to look at, on desktop and phone. Use the theme page for styles.
- Run a full `quarto render` (no file name) after every fixed issue, and always before committing `_site/`. Outside of that, ask first: it rewrites `_site/`, which is what gets published.
- `quarto preview` also writes to `_site/`, shows drafts as if they were published, and leaves old entries in the search index. Never commit `_site/` straight after a preview: stop it and do a full render first.
- A render that passes doesn't prove a change shows up: look for it in the generated HTML or CSS.
