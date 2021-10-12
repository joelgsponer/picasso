#*******************************************************************************
#*************************         Dark theme         **************************
#*******************************************************************************
#' Dark theme for ggplot 2
#'
#' @return
#' @export
#'
#' @examples
theme_dark <- function() {
  font <- "Lato"
  ggplot2::theme(
    text = ggplot2::element_text(family = font, colour = "white"),
    plot.title = ggplot2::element_text(size = 20, face = "bold", hjust = 0, vjust = 2),
    plot.subtitle = ggplot2::element_text(size = 14, hjust = 0, vjust = 2),
    panel.background = ggplot2::element_rect(fill = "black"),
    plot.background = ggplot2::element_rect(fill = "black"),
    panel.border = ggplot2::element_rect(color = "white", fill = NA),
    strip.background = ggplot2::element_rect(fill = "black"),
    legend.position = "bottom",
    legend.background = ggplot2::element_rect(fill = "black"),
    legend.box.background = ggplot2::element_rect(fill = "black"),
    legend.key = ggplot2::element_rect(fill = "black"),
    axis.text = ggplot2::element_text(colour = "white"),
    panel.grid = ggplot2::element_blank(),
    strip.text.x = ggplot2::element_text(color = "white"),
    strip.text.y = ggplot2::element_text(color = "white"),
  )
}
# ===============================================================================
#' picasso for ggplot 2
#'
#' @return
#' @export
#'
#' @examples
theme_picasso <- function() {
  font <- "Lato"
  ggplot2::theme(
    text = ggplot2::element_text(family = font, colour = "#231F20FF"),
    plot.title = ggplot2::element_text(size = 20, face = "bold", hjust = 0, vjust = 2),
    plot.subtitle = ggplot2::element_text(size = 14, hjust = 0, vjust = 2),
    panel.background = ggplot2::element_rect(fill = "white"),
    plot.background = ggplot2::element_rect(fill = "white"),
    panel.border = ggplot2::element_rect(color = "#231F20FF", fill = NA),
    strip.background = ggplot2::element_rect(fill = "white"),
    legend.position = "bottom",
    legend.background = ggplot2::element_rect(fill = "white", colour = "white"),
    legend.key = ggplot2::element_rect(fill = "white"),
    axis.text = ggplot2::element_text(colour = "#231F20FF"),
    panel.grid = ggplot2::element_line(colour = ggplot2::alpha("#231F20FF", 0.5), size = 0.1),
    strip.text.x = ggplot2::element_text(color = "#231F20FF"),
    strip.text.y = ggplot2::element_text(color = "#231F20FF"),
  )
}
# ===============================================================================
#' Picasso roche style
#' @export
style_roche <- function(p, n.breaks = 10) {
  p +
    picasso::roche_scale_fill_discrete() +
    ggplot2::scale_y_continuous(n.breaks = 20) +
    ggplot2::scale_x_continuous(n.breaks = 20) +
    picasso::theme_picasso()
}
# ===============================================================================
