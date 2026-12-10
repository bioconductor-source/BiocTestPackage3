test_that("scaleDummy rescales to range", {
    expect_equal(scaleDummy(1:5), c(0, 0.25, 0.5, 0.75, 1))
    expect_equal(range(scaleDummy(c(3, 9, 6), -1, 1)), c(-1, 1))
})

test_that("scaleDummy validates input", {
    expect_error(scaleDummy(c(2, 2)), "two distinct")
    expect_error(scaleDummy(1:3, lower = 1, upper = 0))
})
