#' Draws the boxplot by core competency
#'
#' @param ss A score_set object
#' @return A ggplot object
#' @examples
#' scores <- read_scores("student_scores.csv")
#' scores <- clean_scores(scores)
#' one <- filter_student(scores, "Emma Mitchell")  # use any student name from the file
#' sm <- section_summary(one)
#' ss <- make_score_set(one, sm)
#' plot_scores(ss)
#' @export
plot_scores <- function(ss) {
  ggplot2::ggplot(ss$data, ggplot2::aes(x = section, y = score)) +
    ggplot2::geom_boxplot()
}
