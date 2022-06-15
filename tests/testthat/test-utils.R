test_that("utils works", {
  testthat::expect_true(picasso::is_dark("black"))
  testthat::expect_false(picasso::is_dark("white"))
})
