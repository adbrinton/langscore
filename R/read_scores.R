#' Reads the CSV of a student’s scores
#'
#' @param path Path to the CSV file
#' @return A data frame with columns date, student, section, score
#' @examples
#' scores <- read_scores("student_scores.csv")
#' @export
read_scores <- function(path) {
  read.csv(path)
}
