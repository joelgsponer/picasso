test_that("multiplication works", {
  colors <- picasso::roche_palette_discrete(5, 1)
  colors <- barplot(1:length(colors), col = colors)
})
