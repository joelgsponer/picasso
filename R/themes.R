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
  ggplot2::theme(
    text = ggplot2::element_text(colour = "white"),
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
  ggplot2::theme(
    text = ggplot2::element_text(family = "Lato", colour = "#231F20FF"),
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
    ggplot2::scale_y_continuous(n.breaks = n.breaks) +
    ggplot2::scale_x_continuous(n.breaks = n.breaks) +
    picasso::theme_picasso()
}
# ===============================================================================
# =================================================
#' @title
#' MISSING_TITLE
#' @description
#' @detail
#' @param
#' @return
#' @export
theme_void <- function() {
  ggplot2::theme(
    plot.margin = ggplot2::margin(0, 0, 0, 0, "cm"),
    panel.spacing = grid::unit(0, "cm"),
    legend.position = "none",
    panel.background = ggplot2::element_rect(fill = "transparent"), # transparent panel bg
    plot.background = ggplot2::element_rect(fill = "transparent", color = NA), # transparent plot bg
    panel.grid.major = ggplot2::element_blank(), # remove major gridlines
    panel.grid.minor = ggplot2::element_blank(), # remove minor gridlines
    legend.background = ggplot2::element_rect(fill = "transparent"), # transparent legend bg
    legend.box.background = ggplot2::element_rect(fill = "transparent") # transparent legen
  )
}
# =================================================
#' @title
#' MISSING_TITLE
#' @description
#' @detail
#' @param
#' @return
#' @export
hide_title <- function() {
  ggplot2::theme(
    plot.title = ggplot2::element_blank()
  )
}
# =================================================
#' @title
#' MISSING_TITLE
#' @description
#' @detail
#' @param
#' @return
#' @export
hide_legend <- function() {
  ggplot2::theme(
    legend.position = "none"
  )
}
# ===============================================================================
#' @title
#' MISSING_TITLE
#' @description
#' @detail
#' @param
#' @return
#' @export
hide_y_axis <- function() {
  ggplot2::theme(
    axis.text.y = ggplot2::element_blank(),
    axis.ticks.y = ggplot2::element_blank(),
    axis.title.y = ggplot2::element_blank()
  )
}
# =================================================
#' @title
#' MISSING_TITLE
#' @description
#' @detail
#' @param
#' @return
#' @export
hide_x_axis <- function() {
  ggplot2::theme(
    axis.text.x = ggplot2::element_blank(),
    axis.ticks.x = ggplot2::element_blank(),
    axis.title.x = ggplot2::element_blank()
  )
}
# =================================================
