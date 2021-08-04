#' Roche color definitions -------------------------------------------------
#' @export
roche_colors_rgb <- function() {
  list(
    green = list(red = 48, green = 167, blue = 106),
    purple = list(red = 124, green = 64, blue = 157),
    yellow = list(red = 245, green = 200, blue = 0),
    red = list(red = 226, green = 38, blue = 70),
    violet = list(red = 109, green = 74, blue = 164),
    apple = list(red = 238, green = 154, blue = 54),
    lightblue = list(red = 85, green = 135, blue = 204),
    blue = list(red = 51, green = 108, blue = 190),
    grey = list(red = 172, green = 173, blue = 177),
    black = list(red = 35, green = 31, blue = 32)
  )
}

#' shades ------------------------------------------------------------------
#' @export
roche_shades_red <- function() {
  tibble::tibble(
    shade = c(1, .75, .5, .25),
    red = c(226, 231, 236, 245),
    green = c(38, 107, 152, 203),
    blue = c(79, 107, 152, 203)
  ) %>%
    tidyr::gather(key = "key", value = "value", -shade)
}


#' shades ------------------------------------------------------------------
#' @export
roche_shades_purple <- function() {
  tibble::tibble(
    shade = c(1, .75, .5, .25),
    red = c(123, 148, 176, 211),
    green = c(61, 104, 144, 196),
    blue = c(158, 177, 196, 224)
  ) %>%
    tidyr::gather(key = "key", value = "value", -shade)
}

#' shades ------------------------------------------------------------------
#' @export
roche_shades_blue <- function() {
  list(
    "1"    = list(red = 54, green = 115, blue = 197),
    "0.75" = list(red = 80, green = 131, blue = 203),
    "0.5"  = list(red = 134, green = 163, blue = 219),
    "0.25" = list(red = 190, green = 204, blue = 234)
  )
}

#' shades ------------------------------------------------------------------
#' @export
convert_to_tibble <- function(d) {
  purrr::map_df(d, function(x) {
    return(x)
  }) %>%
    dplyr::mutate(shade = as.numeric(names(d))) %>%
    tidyr::gather(key = "key", value = "value", -shade)
}

#' calculate shades --------------------------------------------------------
#' @export
select_shades <- function(color) {
  switch(color,
    "red" = picasso::convert_to_tibble(picasso::roche_shades_red()),
    "purple" = picasso::convert_to_tibble(picasso::roche_shades_purple()),
    "blue" = picasso::convert_to_tibble(picasso::roche_shades_blue())
  )
}

#' shades ------------------------------------------------------------------
#' @export
roche_lm_shades <- function(color) {
  if (is.character(color)) d <- picasso::select_shades(color)
  f <- function(x) lm(value ~ shade, data = x)

  d %>%
    waRRior::named_group_split(key) %>%
    purrr::map(f)
}

#' shades ------------------------------------------------------------------
#' @export
predict_color <- function(color, shade) {
  f <- function(x) {
    unname(predict(x, newdata = data.frame(shade = shade)))
  }
  purrr::map(roche_lm_shades(color), f)
}


#' Convert all colors to RGB -----------------------------------------------
#' @export
roche_colors <- function(project_colors = F) {
  f <- function(x) picasso::roche_color(color = x)
  res <- purrr::map(picasso::roche_colors_rgb(), f)
  if (project_colors) res <- c(list("blue", "red", "black"), res)
  return(res)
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

#' Shade palette -----------------------------------------------------------
#' @export
roche_palette_shade <- function(color, n, alpha = 1) {
  f_pred <- function(x) {
    picasso::predict_color(color, x)
  }

  f_color <- function(x) {
    picasso::roche_color(x, alpha = alpha)
  }
  shades <- purrr::accumulate(rep(1 / n, n), sum)
  purrr::map_chr(purrr::map(shades, f_pred), f_color)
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
