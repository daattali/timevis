#' Run examples of using timevis in a Shiny app [DEPRECATED]
#'
#' This example is also
#' \href{https://daattali.com/shiny/timevis-demo/}{available online}.\cr\cr
#' **Deprecation Notice:** This function is no longer required since Shiny version
#' 1.8.1 (March 2024). This function will be removed in a future release of \{timevis\}.
#' You can use `shiny::runExample("demo", package = "timevis")` instead of
#' `timevis::runExample()`.
#'
#' @examples
#' if (interactive()) {
#'   runExample()
#' }
#' @export
runExample <- function() {
  message("WARNING: `timevis::runExample()` is deprecated. Please upgrade to {shiny} version 1.8.1 ",
          "and use `shiny::runExample(\"demo\", package = \"timevis\")` instead.\n")

  appDir <- system.file("examples-shiny", "demo", package = "timevis")
  if (appDir == "") {
    stop("Could not find example directory. Try re-installing `timevis`.",
         call. = FALSE)
  }

  shiny::runApp(appDir, display.mode = "normal")
}
