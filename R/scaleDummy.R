#' Scale a numeric vector to a range
#'
#' Linearly rescales a numeric vector so that its values span
#' \code{[lower, upper]}.
#'
#' @param x A numeric vector with at least two distinct values.
#' @param lower \code{numeric(1)} Lower bound of the target range.
#' @param upper \code{numeric(1)} Upper bound of the target range.
#'
#' @return A numeric vector the same length as \code{x}.
#'
#' @author Lori Shepherd
#'
#' @examples
#' scaleDummy(1:5)
#' scaleDummy(c(10, 20, 30), lower = -1, upper = 1)
#'
#' @export
scaleDummy <- function(x, lower = 0, upper = 1) {
    .checkNumeric(x)
    stopifnot(is.numeric(lower), is.numeric(upper), lower < upper)
    rng <- range(x, na.rm = TRUE)
    if (rng[1] == rng[2])
        stop("'x' must contain at least two distinct values", call. = FALSE)
    lower + (x - rng[1]) / (rng[2] - rng[1]) * (upper - lower)
}
