# lkamogawa_quarto

Source of my website, https://lkamogawa.com, made with [Quarto](https://quarto.org) and published by Cloudflare Pages.

> [!IMPORTANT]
> **Before every push, stop `quarto preview`, run a full `quarto render` and commit `_site/`.**
>
> Cloudflare publishes `_site/` as it was committed. Without a render, the live site keeps the old pages, with no error. After a preview, `_site/` can contain drafts as if they were published.

## Set up a new computer

1. Install these versions:
   - [Quarto 1.11.10](https://github.com/quarto-dev/quarto-cli/releases/tag/v1.11.10). Another version stops with an error, because of `quarto-required` in `_quarto.yml`.
   - R 4.6.2, with [rig](https://github.com/r-lib/rig): `rig add 4.6.2`, then `rig default 4.6.2`.
2. Clone the repository, switch to `dev` and install the R packages, with the versions in `renv.lock`:

   ```bash
   git clone git@github.com:LKamogawa/lkamogawa_quarto.git
   cd lkamogawa_quarto
   git switch dev
   Rscript -e 'renv::restore()'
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

To cite sources, I put a `references.bib` in the folder of the post, add `bibliography: references.bib` at the top, and write `[@key]` in the text. The cheat sheet (`blog/cheat-sheet/`) has examples of this and of everything else a post can use.

Almost every element can have a hover text, for example `![Caption](file.png "Hover text")`. It doesn't show on phones, so I only use it for extras.

Next to the author, a post shows its dates and its reading time:

- `date` is the publication date. I set it by hand.
- `date-modified` is written by `quarto render`, in posts changed since the last commit. So I render first and commit after. It starts the day after `date`.
- For a change that isn't worth a new date: `KEEP_DATES=1 quarto render`, then commit.

### Charts

I use `echarts4r`. Charts get the colours and fonts of the site by themselves, in both themes. There's an example in the cheat sheet. Add `e_aria(enabled = TRUE)` to describe the chart to screen readers.

For interactive tables, I use `reactable`. They get the colours of the site in both themes too.

`ggplot2` plots are drawn twice, for the light and the dark theme, and follow the switch too. To change their look, add `theme(...)`. A complete theme, such as `theme_minimal()`, replaces the colours of the site, so the plot stays white in both. Base R plots are always light.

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

They're in `_brand.yml`, for the light and the dark theme. After changing a colour, render each post that has ggplot2 or base R plots on its own (`quarto render blog/<name>/index.qmd`), then the whole site. This runs their R code again: see "Old posts after an update". The Home background has its own colours, in `resources/styles/homepage.css`.

## Publish

`dev` is where I work, `preview-main` is the test site and `main` is the live site. I never commit directly to the last two.

1. `git push origin dev:preview-main`, then check the test site on desktop and phone.
2. `git fetch`, then `git push origin origin/preview-main:main`, and check https://lkamogawa.com.

**If something goes wrong:** in Cloudflare, open the Pages project, then **Deployments**, and roll back. Then fix it on `dev`.

## Maintenance

Update one thing at a time. After each update, render the cheat sheet on its own as a test (`quarto render blog/cheat-sheet/index.qmd`), then the whole site. Check it and Home, and commit.

- **Quarto:** install the new version, then change it in `_quarto.yml` (`quarto-required`) and in this file. Check that the dates and the reading time still show in the cheat sheet. If something broke, see "If an update breaks something".
- **New R package in a post:** in R, `renv::install("name")`, use it in the post, then `renv::snapshot()`.
- **Update the R packages:** `renv::update()`, render, then `renv::snapshot()`. To undo it before the snapshot: `renv::restore()`.
- **R:** install the new version with `rig`, run `renv::restore()`, then `renv::snapshot()`, and change it in this file.

### If an update breaks something

First, go back: install the old version again. The site stays as it was.

These are the parts that Quarto doesn't have by itself. Each one can be removed on its own, and the rest of the site keeps working:

| Part | To remove it | What I lose |
| --- | --- | --- |
| Reading time of posts | `reading-time.lua` and `template-partials` in `blog/_metadata.yml` | It still shows in the list of posts |
| Modified date | `pre-render` in `_quarto.yml` | I write `date-modified` by hand |
| Dark R plots | the "ggplot2 plots" part of `.Rprofile`, and `r-plots.html` in `blog/_metadata.yml` | Plots are light in both themes, and have no hover text |
| Colours of charts | `echarts-theme.html` in `blog/_metadata.yml` | Charts get the look of `echarts4r` |
| Colours of interactive tables | the "reactable" part of `.Rprofile` | Tables can't be read in the dark theme: each one needs its own `theme` |
| Axiom and Assumption | `math-types.lua` in `blog/_metadata.yml` | Those two cross-references |

After changing `.Rprofile`, render each post with plots or tables on its own.

### Old posts after an update

A full `quarto render` reuses their saved results, so updates don't affect them. Their R code runs again, with the new versions, only if I edit the post or render it on its own. Then I check the result before committing.

If a post breaks, I give it its old packages:

1. Find the commit from when it last worked: `git log -- blog/<name>/index.qmd`.
2. Save the package versions of that commit next to the post:

   ```bash
   git show <commit>:renv.lock > blog/<name>/renv.lock
   ```

3. Start the first R block of the post with `renv::use(lockfile = "renv.lock")`.

### Cloudflare

- **`www.lkamogawa.com`** redirects to the main address with a Redirect Rule in Cloudflare. It needs the `www` DNS record and custom domain.
