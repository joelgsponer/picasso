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
    panel.background = ggplot2::element_rect(fill = "black"),
    plot.background = ggplot2::element_rect(fill = "black"),
    strip.background = ggplot2::element_rect(fill = "black"),
    legend.background = ggplot2::element_rect(fill = "black"),
    legend.box.background = ggplot2::element_rect(fill = "black"),
    legend.key = ggplot2::element_rect(fill = "black"),
    axis.text = ggplot2::element_text(colour = "white"),
    panel.grid = ggplot2::element_blank(),
    strip.text.x = ggplot2::element_text(color = "white"),
    strip.text.y = ggplot2::element_text(color = "white"),
  )
}
