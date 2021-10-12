test_that("multiplication works", {
  colors <- picasso::roche_colors()
  barplot(1:length(colors), col = colors)

  testthat::expect_equal(picasso::roche_colors("white"), "#FFFFFFFF")

  colors <- picasso::roche_shades_blue()
  barplot(1:length(colors), col = colors)

  colors <- picasso::roche_shades_purple()
  barplot(1:length(colors), col = colors)

  colors <- picasso::roche_shades_red()
  barplot(1:length(colors), col = colors)

  colors <- picasso::roche_palette_alpha("blue")(10)
  barplot(1:length(colors), col = colors)

  colors <- picasso::roche_palette_ramp(c("red", "green", "blue"))(10)
  barplot(1:length(colors), col = colors)
})
