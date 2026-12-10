#' Add two numeric vectors
#'
#' A trivial function that adds two numeric vectors element-wise. It exists
#' only to provide exported code for testing purposes.
#'
#' @param x A numeric vector.
#' @param y A numeric vector of the same length as \code{x}, or length 1.
#'
#' @return A numeric vector, \code{x + y}.
#'
#' @author Lori Shepherd
#'
#' @examples
#' dummyAdd(1:3, 4:6)
#' dummyAdd(c(1.5, 2.5), 1)
#'
#' @export
dummyAdd <- function(x, y) {
    .checkNumeric(x, "x")
    .checkNumeric(y, "y")
    if (length(y) != 1L && length(y) != length(x))
        stop("'y' must have length 1 or the same length as 'x'",
            call. = FALSE)
    x + y
}
