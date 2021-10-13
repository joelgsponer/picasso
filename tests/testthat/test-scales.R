test_that("multiplication works", {
  colors <- picasso::roche_palette_discrete(5, 1)
  colors <- barplot(1:length(colors), col = colors)

  ggplot2::ggplot(
    palmerpenguins::penguins,
    ggplot2::aes(
      x = bill_length_mm,
      y = bill_depth_mm,
      color = flipper_length_mm
    )
  ) +
    ggplot2::geom_point() +
    ggplot2::scale_color_gradientn(colours = c(picasso::roche_colors("red"), "black", picasso::roche_colors("blue")))
})
