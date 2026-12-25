# To do

Found on 2026-12-25 by reading the code, the generated pages in `_site/`, Quarto 1.11.10's own files and the live site. Ticked items are fixed and rendered.

The `_` at the start of this file's name keeps Quarto from publishing it as a page.

## Worth fixing

- [x] **"View source" links are broken.** `repo-branch` in `_quarto.yml` is `published`, but GitHub only has `dev`, `preview-main` and `main`. Should be `main`. Only posts show this link.
- [x] **Search finds deleted text.** `_site/search.json` still has two About sections that no longer exist, "About me" and "About this website". Quarto only updates the index entries it renders again, so old ones stay. A full `quarto render` rebuilds it.
- [ ] **The site can go stale, or publish drafts in lists.** `_site/` is committed and deployed as it is, so a forgotten render publishes old pages. `quarto preview` also writes to `_site/`, and treats drafts as visible. Always run a full `quarto render` after previewing and before committing. Options: a check before pushing, or rendering in GitHub Actions.
- [x] **Page titles are incomplete.** `index.qmd` and `about/about.qmd` have `title: ""`, so both are shared as "– Leonardo Kamogawa's website", About's browser tab says "about", and About has no name in search results. Try `pagetitle`, and check `og:title` and `twitter:title` in the generated HTML. About also has no description. Leonardo writes the texts.
- [x] **Main headings are missing.** Home has no `h1`. About has an empty one, from the lone `#` in `about/about.qmd` that is used as a spacer. Replace the spacer with CSS, and give each page one real `h1` (it can be visually hidden). Leonardo writes the texts.
- [x] **Images without alt text.** The home business card, which holds all the text of that page, the About photo and the 404 cat. Leonardo writes the texts.
- [x] **The RSS menu has no name for screen readers.** It's only an icon, and the `aria-label`s in `_quarto.yml` are on its two items, where Quarto ignores them. Put one on the menu itself. Leonardo writes the text.
- [x] **The home image is heavy.** `opengraph.png` is 4096×2476 (448 KB), and is both the business card and the social preview. Make a smaller version for each use.

## Smaller cleanup

- [ ] **Two addresses for the same site.** `lkamogawa.com` and `www.lkamogawa.com` both answer, without a redirect or a canonical link. Redirect `www` to the main address in Cloudflare. The business card shows the `www` one, so it must keep working.
- [x] **`/about/` gives a 404.** The page is at `/about/about`, while the blog is at `/blog/`. Renaming the files to `about/index.qmd` and `license/index.qmd` would match, with `aliases` for the old addresses.
- [x] **Repeated colours.** The palette is typed by hand in `styles.scss` and again in `homepage.css`. CSS custom properties defined once in `styles.scss` could serve both. `_brand.yml` is an alternative, but only worth it if the same look is wanted in slides, PDFs or Shiny apps.
- [x] **Link hover colour.** `a:hover` uses `!important` with the normal red, which overrides the darker `$link-hover-color`. Keep one of them.
- [x] **No fallback fonts.** Add `sans-serif`, `serif` and `monospace` to the font variables in `styles.scss`.
- [x] **Unused extension.** Kept: `embedio` is meant for future posts. The theme page now tests it.
- [x] **Repeated contact details.** Tested: `{{< var >}}` doesn't work in the links of `_quarto.yml` or of the About template (it's printed as plain text), so they stay repeated.
- [x] **Images from other sites.** Decided: the 404 cat, the Quarto logo and the licence icons keep loading from their original URLs.
- [ ] **Theme page: online or not?** It's live at `/blog/00-theme_page/`, because drafts are `unlinked`. Its text links to `/custom`, which gives a 404. `draft-mode: gone` in `blog/_metadata.yml` would publish drafts as empty pages instead. Leonardo decides, and fixes the link.
- [x] **Theme page: missing cases.** It doesn't test tables, equations, block quotes, margin content, executed R code, or the custom Video and Quote cross-references. Add them before the first real post.
- [ ] **(Leonardo only) CV file details.** Both PDFs carry the title "Leonardo kamogawa" and the author "Leonardo Kamogawa (Japa)", which PDF readers can show. Leonardo decides whether to change them in Canva.
- [ ] **(Leonardo only) CVs and About disagree.** The English CV gives Argus Solutions as the current job and 2016–2020 for the degree. About says Appsilon, and graduated in 2016. Leonardo checks both CVs. They also show a phone number: decide whether it should be public.
- [ ] **Text edits can be missed in posts with R code.** `freeze: true` in `blog/_metadata.yml` makes a full render reuse the old text until the post is rendered alone. `freeze: auto` renders a post again whenever its file changes.
- [ ] **Plots have a white background.** It stands out on the cream page. Set a transparent or cream background for R plots.
- [ ] **Quotes with a caption are centred**, unlike simple quotes. Align them to the left.

## Checked, no problem found

- Links between pages work.
- Red on the cream background has enough contrast (4.63:1; the minimum for normal text is 4.5:1). A lighter red would fail.
- The committed `_site/` homepage is the one that is live. The only differences are added by Cloudflare: email protection and analytics.
