#' Returns only the rows for a chosen student
#'
#' @param data Data frame of scores
#' @param student_name Character string of the chosen student
#' @return Data frame containing only that student
#' @examples
#' scores <- read_scores("student_scores.csv")
#' scores <- clean_scores(scores)
#' one <- filter_student(scores, "Alex Rivera")
#' @export
filter_student <- function(data, student_name) {
  data[data$student == student_name, ]
}
