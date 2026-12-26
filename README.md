# lkamogawa_quarto

Source of my website, https://lkamogawa.com, made with [Quarto](https://quarto.org) and published by Cloudflare Pages.

> [!IMPORTANT]
> **Before every push, stop `quarto preview`, run a full `quarto render` and commit `_site/`.**
>
> Cloudflare publishes `_site/` as it was committed. Without a render, the live site keeps the old pages, with no error. After a preview, `_site/` can contain drafts as if they were published.

## Set up a new computer

1. Install [Git](https://git-scm.com), [Quarto](https://quarto.org/docs/get-started/) (last used: 1.11.10) and [R](https://cran.r-project.org) (4.5 or later; last used: 4.6.2).
2. Clone the repository, switch to `dev` and install the R packages:

   ```bash
   git clone git@github.com:LKamogawa/lkamogawa_quarto.git
   cd lkamogawa_quarto
   git switch dev
   Rscript -e 'install.packages(c("knitr", "rmarkdown", "ggplot2", "yaml"))'
   ```

3. Run `quarto preview`. The site should open at http://localhost:4815.
4. Optional, the Quarto skills for Claude Code:

   ```bash
   claude plugin marketplace add posit-dev/skills --scope project
   claude plugin install quarto@posit-dev-skills --scope project
   ```

## Work on the site

1. `git switch dev`, then `git pull`.
2. Edit with `quarto preview` running, and stop it with `Ctrl+C`.
3. Render and commit everything, including `_site/` and `_freeze/`:

   ```bash
   quarto render
   git status
   git add -A
   git commit -m "update: what changed"
   git push
   ```

I write the texts. Claude writes the alt texts and works on the design and the settings, following `CLAUDE.md`.

### Posts

Create `blog/<name>/index.qmd`. It's a draft until I add `draft: false` at the top. Drafts aren't listed, but anyone with the address can read them.

### Keep links working

A page's address is its folder: `blog/<name>/index.qmd` is `/blog/<name>/`. Changing the title or the text doesn't break it.

- Choose a short folder name once, without dates or numbers.
- If I rename, move or replace a page, I add the old address to the top of the new file, and never remove it:

  ```yaml
  aliases:
    - /blog/old-name/
  ```

- To update a CV, replace the file and keep its name.
- To share a link to a section, give it a fixed name: `## My heading {#my-section}`.

### Colours and fonts

They're in `_brand.yml`, for the light and the dark theme. After changing a colour, render each post that has plots on its own (`quarto render blog/<name>/index.qmd`), then the whole site. The Home background has its own colours, in `resources/styles/homepage.css`.

## Publish

`dev` is where I work, `preview-main` is the test site and `main` is the live site. I never commit directly to the last two.

1. `git push origin dev:preview-main`, then check the test site on desktop and phone.
2. `git fetch`, then `git push origin origin/preview-main:main`, and check https://lkamogawa.com.

**If something goes wrong:** in Cloudflare, open the Pages project, then **Deployments**, and roll back. Then fix it on `dev`.

## Maintenance

- **Updating Quarto:** render, check Home and the theme page (`blog/00-theme_page/`), commit, and update the version above.
- **New R package in a post:** add it to the install command above.
- **`www.lkamogawa.com`** redirects to the main address with a Redirect Rule in Cloudflare. It needs the `www` DNS record and custom domain.
