require(upxdvir)
require(testthat)

test_that("can initialise the engine", {
    suppressWarnings(upxdvir:::initialiseEngine())
    e <- xdvir:::getEngine.character("uptex")
    expect_equal(e$name, "upTeX")
    expect_equal(e$preamble, c(
        "\\pagestyle{empty}",
        "\\usepackage{pxrubrica}",
        "\\usepackage{plext}",
        "\\setlength{\\parindent}{0pt}"
    ))
})

test_that("can build uptex args", {
    test_that("can build uptex args", {
        win <- upxdvir:::getPlatform() == "windows"
        dir <- if (win) "/path/to/windows" else "/path/to/not/windows"
        expected <- if (win) {
            paste0(
                "-latex=\"uplatex -output-comment=\\\"signature\\\"\" ",
                "\"-output-directory=", dir, "\" ",
                "-auxdir=", dir,
                " -outdir=", dir, " -dvi"
            )
        } else {
            paste0(
                "-latex=\"uplatex -output-comment='signature'",
                " '-output-directory=", dir, "'\" ",
                "-auxdir=", dir,
                " -outdir=", dir, " -dvi"
            )
        }
        expect_equal(
            upxdvir:::buildUpTeXargs("signature", dir),
            expected
        )
    })
})
