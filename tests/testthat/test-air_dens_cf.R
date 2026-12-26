context("tests for air_dens_cf")

test_that("temperature only", {
  expect_equal(air_dens_cf(20, 760), 1)
})
test_that("pressure only", {
  expect_equal(signif(air_dens_cf(30, 760), 7), 1.034112)
})
test_that("temperature and pressure change", {
  expect_equal(signif(air_dens_cf(20, 780), 6), 0.974359)
})
test_that("reference pressure other than 760 mm Hg", {
  expect_equal(air_dens_cf(20, 750, T.ref = 20, P.ref = 750), 1)
  expect_equal(signif(air_dens_cf(22, 740, T.ref = 22, P.ref = 750), 6), 1.01351)
})
