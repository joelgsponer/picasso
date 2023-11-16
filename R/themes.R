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
# -----
#' Theme Clean
#' @export
theme_clean <- function(base_size = 12, base_family = "Lato") {
  half_line <- base_size / 2
  theme(
    text = element_text(
      family = base_family, face = "plain", colour = "black", size = base_size,
      lineheight = 0.9, hjust = 0.5, vjust = 0.5, angle = 0, margin = margin(), debug = FALSE
    ),
    axis.line = element_blank(),
    axis.line.x = NULL,
    axis.line.y = NULL,
    axis.text = element_text(size = base_size * 1.1, colour = "black"),
    axis.text.x = element_text(margin = margin(t = 0.8 * half_line / 2), vjust = 1),
    axis.text.x.top = element_text(margin = margin(b = 0.8 * half_line / 2), vjust = 0),
    axis.text.y = element_text(margin = margin(r = 0.8 * half_line / 2), hjust = 1),
    axis.text.y.right = element_text(margin = margin(l = 0.8 * half_line / 2), hjust = 0),
    axis.ticks = element_line(colour = "black", size = 0.3),
    axis.ticks.length = unit(half_line / 2, "pt"),
    axis.ticks.length.x = NULL,
    axis.ticks.length.x.top = NULL,
    axis.ticks.length.x.bottom = NULL,
    axis.ticks.length.y = NULL,
    axis.ticks.length.y.left = NULL,
    axis.ticks.length.y.right = NULL,
    axis.title.x = element_text(margin = unit(c(3.5, 0, 0, 0), "mm"), vjust = 1, size = base_size * 1.3, face = "bold"),
    axis.title.x.top = element_text(margin = margin(b = half_line), vjust = 0),
    axis.title.y = element_text(angle = 90, margin = unit(c(0, 3.5, 0, 0), "mm"), vjust = 1, size = base_size * 1.3, face = "bold"),
    axis.title.y.right = element_text(angle = -90, margin = margin(l = half_line), vjust = 0),
    legend.background = element_rect(colour = NA),
    legend.spacing = unit(0.4, "cm"),
    legend.spacing.x = NULL,
    legend.spacing.y = NULL,
    legend.margin = margin(0.2, 0.2, 0.2, 0.2, "cm"),
    legend.key = element_rect(fill = "grey20", colour = "grey20"),
    legend.key.size = unit(1.2, "lines"),
    legend.key.height = NULL,
    legend.key.width = NULL,
    legend.text = element_text(size = rel(0.9)),
    legend.text.align = NULL,
    legend.title = element_text(hjust = 0, size = rel(1)),
    legend.title.align = NULL,
    legend.position = "right",
    legend.direction = NULL,
    legend.justification = "center",
    legend.box = NULL,
    legend.box.margin = margin(0, 0, 0, 0, "cm"),
    legend.box.background = element_blank(),
    legend.box.spacing = unit(0.4, "cm"),
    panel.background = element_rect(fill = NA, colour = NA),
    panel.border = element_rect(colour = "black", fill = NA, size = rel(2)),
    panel.grid = element_blank(),
    panel.grid.major = element_line(colour = "transparent"),
    panel.grid.minor = element_line(colour = "transparent"),
    panel.spacing = unit(base_size / 2, "pt"),
    panel.spacing.x = NULL,
    panel.spacing.y = NULL,
    panel.ontop = FALSE,
    strip.background = element_rect(fill = "grey20", colour = "black"),
    strip.text = element_text(colour = "black", size = base_size * 1.1, face = "bold"),
    strip.text.x = element_text(margin = margin(t = half_line, b = half_line)),
    strip.text.y = element_text(angle = -90, margin = margin(l = half_line, r = half_line)),
    strip.placement = "inside",
    strip.placement.x = NULL,
    strip.placement.y = NULL,
    strip.switch.pad.grid = unit(0.1, "cm"),
    strip.switch.pad.wrap = unit(0.1, "cm"),
    plot.background = element_rect(colour = NA),
    plot.title = element_text(size = base_size * 1.8, hjust = 0, vjust = 1, face = "bold", margin = margin(b = half_line * 1.2)),
    plot.subtitle = element_text(size = base_size, hjust = 0, vjust = 1, margin = margin(b = half_line * 0.9)),
    plot.caption = element_text(size = rel(0.9), hjust = 1, vjust = 1, margin = margin(t = half_line * 0.9), color = "white"),
    plot.margin = margin(base_size, base_size, base_size, base_size), complete = T,
    plot.tag = element_text(size = rel(1.5), face = "bold", hjust = 0.5, vjust = 0.5),
    plot.tag.position = "topleft"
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
