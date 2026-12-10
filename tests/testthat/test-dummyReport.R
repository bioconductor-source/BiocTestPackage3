test_that("dummyReport returns a single string", {
    res <- dummyReport(c(2, 4, 6, 8))
    expect_type(res, "character")
    expect_length(res, 1L)
    expect_match(res, "mean=5")
})
