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
    expect_equal(
        upxdvir:::buildUpTeXargs("signature", "/path/to/not/windows"),
        paste0(
            "-latex=\"uplatex -output-comment='signature'",
            " '-output-directory=/path/to/not/windows'\" ",
            "-auxdir=/path/to/not/windows",
            " -outdir=/path/to/not/windows -dvi"
        )
    )
})


test_that("can build uptex args for windows", {
    local_mocked_bindings(
        getPlatform = \() "windows",
        .package = "upxdvir"
    )
    local_mocked_bindings(
        shQuote = function(x, type = "cmd") {
            paste0('"', x, '"')
        },
        .package = "base"
    )

    expect_equal(
        upxdvir:::buildUpTeXargs("signature", "/path/to/windows"),
        paste0(
            "-latex=\"uplatex -output-comment=\"signature\"\" ",
            "\"-output-directory=/path/to/windows\" ",
            "-auxdir=/path/to/windows -outdir=/path/to/windows -dvi"
        )
    )
})
