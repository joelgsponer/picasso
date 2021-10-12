test_that("theming works", {
  ggplot2::ggplot(
    data = iris,
    ggplot2::aes(
      x = Sepal.Length,
      y = Sepal.Width,
      fill = Species
    )
  ) +
    ggplot2::geom_point(pch = 21, color = "grey", size = 3) +
    picasso::roche_scale_fill_discrete() +
    ggplot2::ggtitle("This is a plot", "Just for testing") +
    picasso::theme_dark()

  ggplot2::ggplot(
    data = iris,
    ggplot2::aes(
      y = Sepal.Width,
      fill = Species
    )
  ) +
    ggplot2::geom_bar() +
    picasso::roche_scale_fill_discrete() +
    ggplot2::ggtitle("This is a plot", "Just for testing") +
    picasso::theme_dark()

  p <- ggplot2::ggplot(
    data = iris,
    ggplot2::aes(
      y = Sepal.Width,
      fill = Species
    )
  ) +
    ggplot2::geom_bar() +
    ggplot2::ggtitle("This is a plot", "Just for testing")
  picasso::style_roche(p)

  ggplot2::ggplot(
    data = iris,
    ggplot2::aes(
      x = Sepal.Length,
      y = Sepal.Width,
      fill = Species
    )
  ) +
    ggplot2::geom_point(pch = 21, color = "grey", size = 3) +
    picasso::plasma_scale_fill_discrete(alpha = 0.5) +
    ggplot2::ggtitle("This is a plot", "Just for testing") +
    picasso::theme_dark()

  ggplot2::ggplot(
    data = iris,
    ggplot2::aes(
      x = Sepal.Length,
      y = Sepal.Width,
      fill = Species
    )
  ) +
    ggplot2::geom_point(pch = 21, color = "black", size = 3) +
    picasso::scale_fill_roche() +
    ggplot2::ggtitle("This is a plot", "Just for testing") +
    picasso::theme_picasso()

  ggplot2::ggplot(
    data = mtcars,
    ggplot2::aes(
      x = mpg,
      y = hp,
      fill = as.factor(carb)
    )
  ) +
    ggplot2::geom_point(pch = 21, color = "black", size = 3) +
    picasso::scale_fill_roche() +
    ggplot2::scale_y_continuous(n.breaks = 20) +
    ggplot2::scale_x_continuous(n.breaks = 20) +
    ggplot2::ggtitle("This is a plot", "Just for testing") +
    picasso::theme_picasso()


  p <- ggplot2::ggplot(
    data = mtcars,
    ggplot2::aes(
      x = mpg,
      y = hp,
      fill = as.factor(carb)
    )
  ) +
    ggplot2::geom_point(pch = 21, color = "black", size = 3)
  picasso::style_roche(p)
})
