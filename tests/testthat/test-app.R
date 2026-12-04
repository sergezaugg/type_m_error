


test_that("Shiny application can be loaded", {
  
  app <- shiny::shinyAppDir(".")
  
  expect_s3_class(app, "shiny.appobj")
  
})



