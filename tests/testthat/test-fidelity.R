library(grid)
library(magick)
library(upxdvir)

strs <- c(
    "このグラフは、自動車の燃費とエンジン排気量との関係を示しています。",
    "エンジン排気量 (Engine Displacement)",
    "燃費 (Miles per gallon)",
    "エンジン排気量と燃費の関係",
    "二次式 $ax^2 + bx + c$ を考えます。",
    "分数 $\\frac{a}{b}$ を計算します（ただし、$b \\neq 0$ とします）。",
    "確率変数 $Z$ は、平均0、分散1の標準正規分布 $Z \\sim \\mathcal{N}(0, 1)$ に従います。",
    "\\aruby{日本語}{Japanese language}を勉強しています。",
    "「こんにちは！」「こんにちは！」" # Problem.
)
len <- length(strs)
fontSizePrefix <- "\\fontsize{12}{14.4}\\selectfont{}"
fragments <- paste0(fontSizePrefix, strs)
fragments <- setNames(fragments, seq_len(len))
options(upxdvir.pfb = TRUE)

generatePdfs <- function() {
    for (nm in names(fragments)) {
        # upxdvir
        cairo_pdf(paste0(nm, "_upxdvir.pdf"))
        grid.uplatex(
            fragments[[nm]],
            gp = gpar(fontfamily = "sans")
        )
        invisible(dev.off())

        # upLaTeX
        rawTex <- author(fragments[[nm]],
            engine = "uptex",
            packages = pxchfonPackage(fontFamily = "sans"),
            documentClass = "utarticle"
        )
        writeLines(rawTex, paste0(nm, "_uplatex.tex"))
        system2("uplatex", paste0(nm, "_uplatex.tex"))
        system2("dvipdfmx", paste0(nm, "_uplatex.dvi"))
    }
}

readTrim <- function(f) image_trim(image_read_pdf(f, density = 300))

compare <- function(strict = FALSE) {
    imgs <- lapply(names(fragments), function(nm) {
        i1 <- readTrim(paste0(nm, "_upxdvir.pdf"))
        i2 <- readTrim(paste0(nm, "_uplatex.pdf"))
        # Compare the dimensions of the cropped images.
        # Ensure they are within 1 pixel of each other.
        info1 <- magick::image_info(i1)
        info2 <- magick::image_info(i2)
        if (strict) {
            stopifnot(abs(info1$width - info2$width) < 2)
            stopifnot(abs(info1$height - info2$height) < 2)
        }
        list(r = i1, tx = i2)
    })
    names(imgs) <- names(fragments)
    for (i in seq(len)) {
        image_write(
            image_compare(imgs[[i]]$r, imgs[[i]]$tx),
            paste0("res", i, ".png")
        )
    }
    invisible(imgs)
}

cleanup <- function(removeResults = FALSE) {
    unlink("*_uplatex*", expand = TRUE)
    unlink("*_upxdvir*", expand = TRUE)
    if (removeResults) {
        unlink("res*.png", expand = TRUE)
    }
}

# This is not a functional unit-test.
# Run the following function to run fidelity
# checks between uplatex + dvipdfmx output and
# upxdvir output.
noRun <- function(strict = FALSE, removeResults = FALSE) {
    generatePdfs()
    compare(strict)
    cleanup(removeResults)
}
