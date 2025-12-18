test_that("standardize_clinical_data works correctly", {
  raw_data <- data.frame(
    subject_id = c("P001", "P002"),
    visit_date = c("2023-01-01", "2023-01-15"),
    result = c("120", "130")
  )

  clean_data <- standardize_clinical_data(raw_data)

  expect_equal(nrow(clean_data), 2)
  expect_true("PatientID" %in% names(clean_data))
  expect_true("Observation" %in% names(clean_data))
  expect_true("Date" %in% names(clean_data))
  expect_equal(clean_data$Observation, c(120, 130))
})

test_that("standardize_clinical_data handles missing columns", {
  raw_data <- data.frame(
    subject_id = c("P001"),
    result = c("120")
  )

  expect_error(standardize_clinical_data(raw_data), "Specified columns not found")
})
