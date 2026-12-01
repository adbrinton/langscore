#' Builds the S3 score_set object
#'
#' @param data Data frame for one student
#' @param summary_df Summary table from section_summary()
#' @return An object of class score_set
#' @examples
#' scores <- read_scores("student_scores.csv")
#' scores <- clean_scores(scores)
#' one <- filter_student(scores, "Emma Mitchell")  # use any student name from the file
#' sm <- section_summary(one)
#' ss <- make_score_set(one, sm)
#' print(ss)
#' @export
make_score_set <- function(data, summary_df) {
  obj <- list(
    data = data,
    summary = summary_df,
    student = unique(data$student)[1]
  )
  class(obj) <- "score_set"
  obj
}

#' @export
print.score_set <- function(x, ...) {
  cat("score_set object\n")
  cat("Student:", x$student, "\n")
  cat("Rows:", nrow(x$data), "\n")
  cat("Sections:", paste(unique(x$data$section), collapse = ", "), "\n")
  invisible(x)
}

#' @export
summary.score_set <- function(object, ...) {
  object$summary
}
