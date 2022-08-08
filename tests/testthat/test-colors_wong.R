test_that("wong colors work", {
  picasso::colors_wong()
  picasso::colors_wong(add_black = FALSE)
  picasso::palette_discrete_wong()(4)
  picasso::palette_discrete_wong(add_black = TRUE)(4)
})
