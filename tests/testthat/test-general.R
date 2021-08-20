test_that("multiplication works", {
  colors <- picasso::roche_colors()
  barplot(1:length(colors), col = colors)

  colors <- picasso::roche_shades_blue()
  barplot(1:length(colors), col = colors)

  colors <- picasso::roche_shades_purple()
  barplot(1:length(colors), col = colors)

  colors <- picasso::roche_shades_red()
  barplot(1:length(colors), col = colors)

  colors <- picasso::roche_palette_alpha("blue", 30)
  barplot(1:length(colors), col = colors)

  colors <- picasso::roche_palette_ramp("green", 10)
  barplot(1:length(colors), col = colors)

  ggplot2::ggplot(mtcars, ggplot2::aes(x = rownames(mtcars), y = mpg, fill = cyl)) +
    ggplot2::geom_col() +
    picasso::theme_dark()
})
