context("runExample")

test_that("shiny::runExample discovers the timevis demo app", {
  skip_if_not(utils::packageVersion("shiny") >= "1.8.1")

  expect_message(
    shiny::runExample(package = "timevis"),
    'Valid examples in \\{timevis\\}: "demo"'
  )

  app_dir <- system.file("examples-shiny", "demo", package = "timevis")
  expect_true(nzchar(app_dir))
  expect_true(file.exists(file.path(app_dir, "ui.R")))
  expect_true(file.exists(file.path(app_dir, "server.R")))
  expect_s3_class(shiny::shinyAppDir(app_dir), "shiny.appobj")
})

test_that("shiny::runExample launches the demo app from inst/examples-shiny/demo", {
  skip_if_not(utils::packageVersion("shiny") >= "1.8.1")
  skip_if_not_installed("testthat", "3.2.0")

  launched_dir <- NULL
  testthat::local_mocked_bindings(
    runApp = function(appDir, ...) {
      launched_dir <<- appDir
      invisible(appDir)
    },
    .package = "shiny"
  )

  shiny::runExample("demo", package = "timevis")
  expect_identical(
    launched_dir,
    normalizePath(system.file("examples-shiny", "demo", package = "timevis"), winslash = "/")
  )
})

test_that("timevis::runExample emits a deprecation message and launches the demo app", {
  skip_if_not_installed("testthat", "3.2.0")

  launched_dir <- NULL
  launched_mode <- NULL
  testthat::local_mocked_bindings(
    runApp = function(appDir, display.mode = "auto", ...) {
      launched_dir <<- appDir
      launched_mode <<- display.mode
      invisible(appDir)
    },
    .package = "shiny"
  )

  expect_message(
    runExample(),
    "WARNING: `timevis::runExample\\(\\)` is deprecated"
  )
  expect_identical(launched_dir, system.file("examples-shiny", "demo", package = "timevis"))
  expect_identical(launched_mode, "normal")
})
