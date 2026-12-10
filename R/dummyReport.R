#' Produce a short text report for a numeric vector
#'
#' Combines \code{\link{summarizeDummy}} output into a single
#' human-readable character string.
#'
#' @param x A numeric vector.
#' @param digits \code{integer(1)} Number of significant digits to display.
#'
#' @return A \code{character(1)} report.
#'
#' @author Lori Shepherd
#'
#' @seealso \code{\link{summarizeDummy}}
#'
#' @examples
#' dummyReport(c(2, 4, 6, 8))
#'
#' @export
dummyReport <- function(x, digits = 3L) {
    s <- summarizeDummy(x, na.rm = TRUE)
    vals <- trimws(formatC(s, digits = digits, format = "g"))
    paste(paste0(names(s), "=", vals), collapse = "; ")
}
