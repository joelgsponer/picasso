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


  colors <- picasso::roche_palette_ramp(picasso::roche_colors("green"), 10)
  barplot(1:length(colors), col = colors)
})
