#' @title Vertically Typeset \LaTeX Fragments
#' @description Extends the \code{xdvir} package with support for vertical
#' typesetting using the up\LaTeX typesetting engine.
#' @details
#' \pkg{upxdvir} enables vertical typesetting using the upLaTeX typesetting
#' engine. A minimal TeX installation (at least), such as \code{tinytex}
#' is recommended to be installed before anything else.
#' For the best experience, the following system dependencies are recommended
#' to be installed:
#' \enumerate{
#'  \item Ubuntu:
#'      latexmk libcurl4-openssl-dev libfontconfig1-dev libfreetype-dev
#'      libfribidi-dev libharfbuzz-dev libjpeg-dev libpng-dev libtiff5-dev 
#'      libuv1-dev libwebp-dev libxml2-dev texlive-lang-japanese
#' \item macOS, Windows:
#'      System dependencies: freetype2, harfbuzz
#'      TeX packages (installed using \code{tlmgr}): latexmk, uplatex,
#'      ptex-fontmaps
#' }
#' Ubuntu dependencies can be installed using \code{apt}.
#' On macOS/Windows, \code{tlmgr} can be used to install them, which
#' should be available once \code{tinytex} has been installed.
#' Refer to \code{vignette("upxdvir")} for more usage information.
#' @seealso \url{https://github.com/sujayanjankar/upxdvir}
#' @seealso \url{https://github.com/pmur002/xdvir}
#' @author Sujay Anjankar \email{sujayanjankar@gmail.com}
#' @aliases upxdvir
"_PACKAGE"
