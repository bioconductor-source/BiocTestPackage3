#' Summarize a numeric vector
#'
#' Computes a small set of summary statistics for a numeric vector.
#'
#' @param x A numeric vector.
#' @param na.rm \code{logical(1)} Remove \code{NA} values before computing?
#'
#' @return A named numeric vector with elements \code{n}, \code{mean},
#'     \code{sd}, \code{min}, and \code{max}.
#'
#' @author Lori Shepherd
#'
#' @importFrom stats sd
#'
#' @examples
#' summarizeDummy(rnorm(10))
#' summarizeDummy(c(1, NA, 3), na.rm = TRUE)
#'
#' @export
summarizeDummy <- function(x, na.rm = FALSE) {
    .checkNumeric(x)
    stopifnot(is.logical(na.rm), length(na.rm) == 1L, !is.na(na.rm))
    if (na.rm)
        x <- x[!is.na(x)]
    fns <- list(n = length, mean = mean, sd = sd, min = min, max = max)
    vapply(fns, function(f) as.numeric(f(x)), numeric(1))
}
