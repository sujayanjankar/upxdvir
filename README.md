# `{upxdvir}`

<!-- TODO: Switch to main. -->

[![{upxdvir} Package Check](https://github.com/sujayanjankar/upxdvir/actions/workflows/package-check.yaml/badge.svg?branch=feature%2Ffirst-implementation)](https://github.com/sujayanjankar/upxdvir/actions/workflows/package-check.yaml)

[![{upxdvir} Code Coverage](https://codecov.io/github/sujayanjankar/upxdvir/branch/feature%2Ffirst-implementation/graph/badge.svg?token=BBHJO1S814)](https://codecov.io/github/sujayanjankar/upxdvir)
  
# `{upxdvir}` {-}

`{upxdvir}` is an extension to [`{xdvir}`](https://cran.r-project.org/package=xdvir) to enable the use of Unicode, and vertically typeset text with `{grid}` and `{ggplot2}` objects. 

## Setup

`{upxdvir}` typesetting pipeline uses the up\LaTeX{} typesetting engine. The following system requirements are required to be installed prior to usage.

A TeX Live installation is required, steps to install a distribution can be found here: https://www.tug.org/texlive/. A minimal installation such as `tinytex` may also be used.

### *nix

The following dependencies should be installed with a package manager, such as `apt`.
Required packages: latexmk, texlive-lang-japanese, libuv1-dev, libfontconfig1-dev, libfreetype-dev, libharfbuzz-dev, libfribidi-dev, libfreetype6-dev, libpng-dev, libtiff5-dev, libjpeg-dev, libwebp-dev, texlive-latex-base

### macOS & Windows

The following can be installed using the `tlmgr` binary which is bundled with TeX installations.

Required packages: ipaex, japanese-otf, latexmk, lm, ptex, ptex-base, ptex-fontmaps, uplatex, uptex, uptex-base, uptex-fonts, pxrubrica, plext

## Usage

Refer to:

```r
vignette("upxdvir")
```
