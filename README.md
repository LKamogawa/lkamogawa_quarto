# lkamogawa_quarto

Source of my website, https://lkamogawa.com, made with [Quarto](https://quarto.org).

> [!IMPORTANT]
> **Run a full `quarto render` before every push, and commit `_site/` with the change.**
>
> Cloudflare Pages publishes the `_site/` folder as it was committed. It doesn't render anything.
>
> - If I forget to render, the live site keeps the old pages, with no error.
> - `quarto preview` also writes to `_site/`, and treats drafts as published. Always stop it and run `quarto render` before committing.

## Set up a new computer

1. Install [Git](https://git-scm.com), [Quarto](https://quarto.org/docs/get-started/) and [R](https://cran.r-project.org). The site was last rendered with Quarto 1.11.10 and R 4.6.2. R must be 4.5 or later, because the theme page uses its built-in `penguins` data.
2. Clone the repository and switch to `dev`. A new clone starts on `main`, the live site.

   ```bash
   git clone git@github.com:LKamogawa/lkamogawa_quarto.git
   cd lkamogawa_quarto
   git switch dev
   ```

3. Install the R packages. Plots need ggplot2 4.0 or later to get the colours of the site.

   ```bash
   Rscript -e 'install.packages(c("knitr", "rmarkdown", "ggplot2", "yaml"))'
   ```

4. Check that everything works. It should open the site at http://localhost:4815.

   ```bash
   quarto preview
   ```

5. Optional, to work with Claude Code: install the Quarto skills.

   ```bash
   claude plugin marketplace add posit-dev/skills --scope project
   claude plugin install quarto@posit-dev-skills --scope project
   ```

## Work on the site

1. Get the latest version: `git switch dev`, then `git pull`.
2. Run `quarto preview` and edit. The page reloads on each save.
3. Stop the preview with `Ctrl+C`.
4. Render the whole site: `quarto render`.
5. Look at what changed with `git status`, then commit the source files together with `_site/` and `_freeze/`.

   ```bash
   git add -A
   git commit -m "update: what changed"
   git push
   ```

### Write a post

1. Create `blog/<name>/index.qmd`.
2. Posts are drafts by default. A draft isn't listed anywhere, but anyone with its address can read it.
3. To publish it, add `draft: false` to the top of the file, between the `---` lines.

### Keep links working

The address of a page comes from its folder: `blog/<name>/index.qmd` is always at `/blog/<name>/`. Titles, dates and text can change without breaking links.

- **Choose the folder name once.** Use a short name, without dates or numbers, such as `blog/shiny-modules/`.
- **If I rename or move a page**, add its old address to the top of the file, and the old link will redirect to the new one:

  ```yaml
  aliases:
    - /blog/old-name/
  ```

- **Never remove an alias.** Someone may still have the old link.
- **If I delete a page**, add its address to the `aliases` of the page that replaces it.
- **Keep the names of the CV files.** To update a CV, replace the file and keep its name.
- **Links to a section** use the text of its heading, and break if I change it. For sections I want to share, set a fixed one: `## My heading {#my-section}`.

## Publish

| Branch | What it is |
| --- | --- |
| `dev` | Where I work |
| `preview-main` | Test site |
| `main` | Live site |

1. Send `dev` to the test site, and check it on desktop and phone:

   ```bash
   git push origin dev:preview-main
   ```

2. If it looks right, publish it:

   ```bash
   git fetch
   git push origin origin/preview-main:main
   ```

I never commit directly to `preview-main` or `main`.

## Where things are

| What | File |
| --- | --- |
| Pages | `index.qmd`, `about/`, `license/`, `404.qmd` |
| Posts | `blog/` |
| Menu, footer and settings | `_quarto.yml` |
| Colours and fonts | `_brand.yml` |
| Styles | `resources/styles/` |
| Page to test styles | `blog/00-theme_page/` |
| Things to do | `_todo.md` |
| Full guide to the design and the settings, also read by Claude | `CLAUDE.md` |
