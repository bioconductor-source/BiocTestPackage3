test_that("summarizeDummy returns expected statistics", {
    res <- summarizeDummy(c(1, 2, 3, 4))
    expect_named(res, c("n", "mean", "sd", "min", "max"))
    expect_equal(res[["n"]], 4)
    expect_equal(res[["mean"]], 2.5)
    expect_equal(res[["min"]], 1)
    expect_equal(res[["max"]], 4)
})

test_that("summarizeDummy handles NA", {
    expect_true(is.na(summarizeDummy(c(1, NA))[["mean"]]))
    expect_equal(summarizeDummy(c(1, NA, 3), na.rm = TRUE)[["mean"]], 2)
    expect_error(summarizeDummy(1:3, na.rm = NA))
})
