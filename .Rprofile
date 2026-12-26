# R reads this file when it starts in this folder, also when Quarto runs the
# code of a post. It gives plots the colours of _brand.yml.

if (file.exists("~/.Rprofile")) source("~/.Rprofile")

local({
  if (file.exists("_brand.yml") && requireNamespace("yaml", quietly = TRUE)) {
    palette <- yaml::read_yaml("_brand.yml")$color$palette

    # ggplot2 (4.0 or later)
    setHook(packageEvent("ggplot2", "onLoad"), function(...) {
      if (utils::packageVersion("ggplot2") >= "4.0.0") {
        ggplot2::theme_set(ggplot2::theme_gray(
          ink = palette$ink, paper = palette$paper, accent = palette$red
        ))
      }
    })

    # Base R plots, in posts
    setHook(packageEvent("knitr", "onLoad"), function(...) {
      knitr::opts_chunk$set(dev.args = list(bg = palette$paper))
    })
  }
})
