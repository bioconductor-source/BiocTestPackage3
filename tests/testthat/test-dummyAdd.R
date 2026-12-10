test_that("dummyAdd adds vectors", {
    expect_identical(dummyAdd(1:3, 4:6), c(5L, 7L, 9L))
    expect_equal(dummyAdd(c(1.5, 2.5), 1), c(2.5, 3.5))
})

test_that("dummyAdd validates input", {
    expect_error(dummyAdd("a", 1), "non-empty numeric")
    expect_error(dummyAdd(1:3, 1:2), "same length")
})
