#' Visualize HSV Range for OpenCV
#'
#' Converts OpenCV-style HSV color ranges to R's HSV color model and
#' visualizes the lower and upper color bounds side by side.
#' A small caption is displayed at the bottom for reference.
#'
#' @param lower Numeric vector of length 3.
#'   Lower HSV boundary as c(H, S, V) where H ∈ [0,360], S,V ∈ [0,255].
#' @param upper Numeric vector of length 3.
#'   Upper HSV boundary as c(H, S, V) where H ∈ [0,360], S,V ∈ [0,255].
#'
#' @returns
#' A list containing the HEX color values for the lower and upper bounds:
#' \itemize{
#'   \item \code{lower_hex} — HEX representation of the lower HSV color.
#'   \item \code{upper_hex} — HEX representation of the upper HSV color.
#' }
#'
#' @export
#'
#' @examples
#' # Basic usage
#' if(!require(remotes)) install.packages("remotes")
#'if (!requireNamespace("hsv4opencv", quietly = TRUE)) {
#'  remotes::install_github("agronomy4future/hsv4opencv", force= TRUE)
#'}
#' library(remotes)
#' library(hsv4opencv)
#'
#'
#' # Detect and visualize green tones (i.e., green pepper)
#' hsv4opencv(lower = c(30, 25, 30), upper = c(90, 255, 255))
#'
#' # Detect and visualize dark red tones (i.e., potato tuber)
#' hsv4opencv(lower = c(0, 50, 50), upper = c(22, 255, 255))
#'
#' # Detect and visualize orange tones (i.e., inside squash)
#' hsv4opencv(lower= c(16, 120, 120), upper= c(28, 255, 255))
hsv4opencv= function(lower = c(0, 50, 50), upper= c(22, 255, 255)) {
  to_rgb= function(hsv) {
    hsv_norm= hsv
    hsv_norm[1]= hsv[1] / 360
    hsv_norm[2:3]= hsv[2:3] / 255
    hsv(h= hsv_norm[1], s= hsv_norm[2], v= hsv_norm[3])
  }

  lower_col= to_rgb(lower)
  upper_col= to_rgb(upper)

  # 레이아웃: 상단 2칸(색상), 하단 1칸(텍스트)
  layout(matrix(c(1, 2, 3, 3), nrow= 2, byrow= TRUE), heights= c(4, 1))
  par(mar= c(1, 1, 3, 1))

  # 왼쪽 박스
  plot.new()
  rect(0, 0, 1, 1, col= lower_col, border= NA)
  title(main= paste0("Lower: ", toupper(lower_col)))

  # 오른쪽 박스
  plot.new()
  rect(0, 0, 1, 1, col= upper_col, border= NA)
  title(main= paste0("Upper: ", toupper(upper_col)))

  # 하단 전체 텍스트 전용 영역
  par(mar= c(0, 0, 0, 0))
  plot.new()
  text(0.5, 0.5,
       "https://agronomy4future.com - All Rights Reserved \n (Jinwook, J.K, Kim)",
       cex= 1.2, col= "black", adj= 0.5)

  invisible(list(lower_hex = lower_col, upper_hex = upper_col))
}
