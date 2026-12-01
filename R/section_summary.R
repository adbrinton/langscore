#' Returns mean, median, and range by section
#'
#' @param data Data frame for one student
#' @return Data frame with one row per section and columns mean, median, range
#' @examples
#' scores <- read_scores("student_scores.csv")
#' scores <- clean_scores(scores)
#' one <- filter_student(scores, "Emma Mitchell")  # use any student name from the file
#' section_summary(one)
#' @export
section_summary <- function(data) {
  means   <- tapply(data$score, data$section, mean)
  medians <- tapply(data$score, data$section, median)
  ranges  <- tapply(data$score, data$section, function(x) diff(range(x)))
  data.frame(
    section = names(means),
    mean = as.numeric(means),
    median = as.numeric(medians),
    range = as.numeric(ranges)
  )
}
