# ===============================================================================
#' Convert to ggiraph mit default options
#' @export
to_ggiraph <- function(p) {
  ggiraph::girafe(
    ggobj = p,
    width_svg = 10,
    options = list(
      ggiraph::opts_sizing(rescale = TRUE, width = 0.8),
      ggiraph::opts_tooltip(
        use_fill = TRUE,
        opacity = .8,
        css = "color:black;padding:2px;border-radius:2px;font-family:'Lato';margin-left:10px;",
      ),
      ggiraph::opts_hover(css = "stroke:black;stroke-width:2px; cursor:pointer;"),
      ggiraph::opts_hover_inv(css = "opacity:0.7;"),
      ggiraph::opts_zoom(max = 5)
    )
  )
}
