test_that("MzTabMParam works", {
    p <- MzTabMParam()
    expect_s4_class(p, "MzTabMParam")
    expect_equal(p@path, tempdir())

    p <- MzTabMParam("other_path")
    expect_equal(p@path, "other_path")

    expect_error(MzTabMParam(c("a", "b")), "length 1")
})
