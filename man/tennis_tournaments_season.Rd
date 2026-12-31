\name{tennis_tournaments_season}
\alias{tennis_tournaments_season}
\title{Every match of one season}
\description{
Every match of one season.
}
\usage{
tennis_tournaments_season(tournament_id, season, has_points = NULL, has_statistics =
  NULL, limit = NULL, page = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{tournament_id}{a tournament id, such as \code{tn_1d50xrzv}.}
  \item{season}{a year, such as 2026.}
  \item{has_points}{\code{TRUE} for matches held point by point only.}
  \item{has_statistics}{\code{TRUE} for matches with statistics only.}
  \item{limit}{rows a page, up to 50.}
  \item{page}{which page.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://tennisdatabaseapi.com/pricing}

Endpoint: \code{GET /v1/tournaments/\{id\}/\{season\}}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
