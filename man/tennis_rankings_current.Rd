\name{tennis_rankings_current}
\alias{tennis_rankings_current}
\title{The singles rankings now, with each player's highest ranking and Elo}
\description{
The singles rankings now, with each player's highest ranking and Elo.
}
\usage{
tennis_rankings_current(tour = NULL, limit = NULL, page = NULL, cursor = NULL, max =
  NULL)
}
\arguments{
  \item{tour}{\code{men} or \code{women}.}
  \item{limit}{rows a page, up to 50.}
  \item{page}{which page.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/rankings}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
