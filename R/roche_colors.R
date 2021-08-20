#' Convert all colors to Hex -----------------------------------------------
#' @export
roche_colors <- function(color = NULL, alpha = 1) {
  f <- function(x) picasso::roche_color(color = x, alpha = alpha)
  res <- purrr::map_chr(picasso::roche_colors_rgb(), f)
  if (is.null(color)) {
    return(res)
  } else {
    return(res[[color]])
  }
}

#' Roche color definitions -------------------------------------------------
#' @export
roche_colors_rgb <- function() {
  res <- list(
    blue = list(red = 51, green = 108, blue = 190),
    green = list(red = 48, green = 167, blue = 106),
    purple = list(red = 124, green = 64, blue = 157),
    apple = list(red = 238, green = 154, blue = 54),
    red = list(red = 226, green = 38, blue = 70),
    yellow = list(red = 245, green = 200, blue = 0),
    violet = list(red = 109, green = 74, blue = 164),
    lightblue = list(red = 85, green = 135, blue = 204),
    grey = list(red = 172, green = 173, blue = 177),
    black = list(red = 35, green = 31, blue = 32)
  )
}

#' shades ------------------------------------------------------------------
#' @export
roche_shades_red <- function(alpha = 1) {
  list(
    "1"    = list(red = 226, green = 38, blue = 79),
    "0.75" = list(red = 231, green = 107, blue = 107),
    "0.5"  = list(red = 236, green = 152, blue = 152),
    "0.25" = list(red = 245, green = 203, blue = 203)
  ) %>%
    purrr::map_chr(~ picasso::roche_color(.x, alpha)) %>%
    unname()
}

#' shades ------------------------------------------------------------------
#' @export
roche_shades_purple <- function(alpha = 1) {
  list(
    "1"    = list(red = 123, green = 61, blue = 158),
    "0.75" = list(red = 148, green = 104, blue = 177),
    "0.5"  = list(red = 176, green = 144, blue = 196),
    "0.25" = list(red = 211, green = 196, blue = 224)
  ) %>%
    purrr::map_chr(~ picasso::roche_color(.x, alpha)) %>%
    unname()
}

#' shades ------------------------------------------------------------------
#' @export
roche_shades_blue <- function(alpha = 1) {
  list(
    "1"    = list(red = 54, green = 115, blue = 197),
    "0.75" = list(red = 80, green = 131, blue = 203),
    "0.5"  = list(red = 134, green = 163, blue = 219),
    "0.25" = list(red = 190, green = 204, blue = 234)
  ) %>%
    purrr::map_chr(~ picasso::roche_color(.x, alpha)) %>%
    unname()
}

#' Convert to RGB ----------------------------------------------------------
#' @export
roche_color <- function(color, alpha = 1) {
  if (is.character(color)) {
    names_roche_colors <- names(picasso::roche_colors_rgb())
    stopifnot(color %in% names_roche_colors)
    color <- picasso::roche_colors_rgb()[[color]]
  }
  ggplot2::alpha(do.call("rgb", c(color, list(maxColorValue = 255))), alpha)
}

#' Alpha palette -----------------------------------------------------------
#' @export
roche_palette_alpha <- function(color, n) {
  if (is.character(color)) {
    names_roche_colors <- names(picasso::roche_colors_rgb())
    stopifnot(color %in% names_roche_colors)
    color <- picasso::roche_colors_rgb()[[color]]
  }

  f <- function(x) {
    picasso::roche_color(color, alpha = x)
  }

  alphas <- purrr::accumulate(rep(1 / n, n), sum)
  return(rev(purrr::map_chr(alphas, f)))
}

#' Palette
# @ export
roche_palette_ramp <- function(color, n) {
  colorRampPalette(colors = c(picasso::roche_colors(color), "white"))(n + 1)[1:n]
}

#' Palette
# @ export
roche_palette_function <- function(color) {
  colorRampPalette(colors = c(picasso::roche_colors(color), "white"))
}
