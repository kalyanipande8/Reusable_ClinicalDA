#' Plot Clinical Trends
#'
#' Creates a visualization of clinical observations over time.
#'
#' @param data A standardized dataframe (output of standardize_clinical_data).
#' @param type Type of plot ("static" for ggplot2, "interactive" for plotly).
#' @return A plot object.
#' @export
#' @import ggplot2
#' @import plotly
plot_clinical_trends <- function(data, type = "static") {
  p <- ggplot(data, aes(x = Date, y = Observation, group = PatientID, color = PatientID)) +
    geom_line() +
    geom_point() +
    theme_minimal() +
    labs(title = "Clinical Observations Over Time", x = "Date", y = "Value")

  if (type == "interactive") {
    return(ggplotly(p))
  } else {
    return(p)
  }
}
