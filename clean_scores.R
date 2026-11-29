#' Drops incomplete rows
#'
#' @param data Data frame from read_scores()
#' @return Data frame with rows that have missing date, student, section, or score removed
#' @examples
#' scores <- read_scores("student_scores.csv")
#' scores <- clean_scores(scores)
#' @export
clean_scores <- function(data) {
  na.omit(data)
}
