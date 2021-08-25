test_that("multiplication works", {
  pal <- picasso::pal_roche(1)
  pal(4)
  picasso::scale_color_roche()
})
