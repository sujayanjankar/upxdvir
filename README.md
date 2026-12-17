# `{upxdvir}`

[![{upxdvir} Package Check](https://github.com/sujayanjankar/upxdvir/actions/workflows/package-check.yaml/badge.svg?branch=main)](https://github.com/sujayanjankar/upxdvir/actions/workflows/package-check.yaml)

[![{upxdvir} Code Coverage](https://codecov.io/github/sujayanjankar/upxdvir/graph/badge.svg?token=BBHJO1S814)](https://app.codecov.io/github/sujayanjankar/upxdvir)

# `{upxdvir}`

`{upxdvir}` is an extension to [`{xdvir}`](https://cran.r-project.org/package=xdvir) to enable the use of Unicode, and vertically typeset text with `{grid}` and `{ggplot2}` objects. 

## Setup

`{upxdvir}` typesetting pipeline uses the up\LaTeX{} typesetting engine. The following system requirements are required to be installed prior to usage.

A TeX Live installation is required, steps to install a distribution can be found here: https://www.tug.org/texlive/. A minimal installation such as `tinytex` may also be used.

### *nix

The following dependencies should be installed with a package manager, such as `apt`.
Required packages: latexmk libcurl4-openssl-dev libfontconfig1-dev libfreetype-dev libfribidi-dev libharfbuzz-dev libjpeg-dev libpng-dev libtiff5-dev libuv1-dev libwebp-dev libxml2-dev texlive-lang-japanese

### macOS & Windows

System dependencies: freetype2, harfbuzz
TeX packages (`tlmgr`): latexmk, uplatex, ptex-fontmaps

## Usage

Refer to:

```r
vignette("upxdvir")
```
