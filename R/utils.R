## Internal helper: validate that input is a non-empty numeric vector.
.checkNumeric <- function(x, arg = "x") {
    if (!is.numeric(x) || length(x) == 0L)
        stop("'", arg, "' must be a non-empty numeric vector", call. = FALSE)
    invisible(TRUE)
}
