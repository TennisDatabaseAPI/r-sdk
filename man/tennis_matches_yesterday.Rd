\name{tennis_matches_yesterday}
\alias{tennis_matches_yesterday}
\title{Yesterday's results}
\description{
Yesterday's results.
}
\usage{
tennis_matches_yesterday(tour = NULL, tier = NULL, limit = NULL, page = NULL, cursor =
  NULL, max = NULL)
}
\arguments{
  \item{tour}{\code{men} or \code{women}.}
  \item{tier}{the level: \code{slam}, \code{tour}, \code{challenger}, \code{itf}, \code{utr}, \code{team} or \code{other}.}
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

Endpoint: \code{GET /v1/results/yesterday}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
