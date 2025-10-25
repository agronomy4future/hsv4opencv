<!-- README.md is generated from README.Rmd. Please edit that file -->
# hsv4opencv
<!-- badges: start -->
<!-- badges: end -->

The goal of the hsv4opencv package is to convert OpenCV-style HSV color ranges to R's HSV color model and
visualizes the lower and upper color bounds side by side.

## Installation

You can install hsv4opencv() like so:

Before installing, please download Rtools (https://cran.r-project.org/bin/windows/Rtools)

``` r
if(!require(remotes)) install.packages("remotes")
if (!requireNamespace("hsv4opencv", quietly = TRUE)) {
  remotes::install_github("agronomy4future/hsv4opencv", force= TRUE)
}
library(remotes)
library(hsv4opencv)
```

## Example

This is a basic code for datacume()

``` r
# Detect and visualize green tones (i.e., green pepper)
  hsv4opencv(lower = c(30, 25, 30), upper = c(90, 255, 255))

# Detect and visualize dark red tones (i.e., potato tuber)
  hsv4opencv(lower = c(0, 50, 50), upper = c(22, 255, 255))

# Detect and visualize orange tones (i.e., inside squash)
  hsv4opencv(lower= c(16, 120, 120), upper= c(28, 255, 255))
```
