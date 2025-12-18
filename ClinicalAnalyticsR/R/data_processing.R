#' Standardize Clinical Data
#'
#' This function processes raw clinical observation data into a standardized format.
#'
#' @param data A dataframe containing raw clinical data.
#' @param patient_col Name of the column containing patient IDs.
#' @param obs_col Name of the column containing observation values.
#' @param date_col Name of the column containing dates.
#' @return A standardized dataframe.
#' @export
#' @import dplyr
standardize_clinical_data <- function(data, patient_col = "subject_id", obs_col = "result", date_col = "visit_date") {
  # Basic validation
  if (!all(c(patient_col, obs_col, date_col) %in% names(data))) {
    stop("Specified columns not found in the dataframe.")
  }

  # Standardization logic
  standardized_data <- data %>%
    rename(
      PatientID = all_of(patient_col),
      Observation = all_of(obs_col),
      Date = all_of(date_col)
    ) %>%
    mutate(
      Date = as.Date(Date),
      Observation = as.numeric(as.character(Observation)) # Ensure numeric conversion handles factors/strings safely
    ) %>%
    filter(!is.na(Observation))

  return(standardized_data)
}
