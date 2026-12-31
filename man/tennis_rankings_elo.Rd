\name{tennis_rankings_elo}
\alias{tennis_rankings_elo}
\title{The players Elo rates highest, overall or on one surface}
\description{
The players Elo rates highest, overall or on one surface. \code{surface} is \code{all}, \code{hard}, \code{clay} or \code{grass}.
}
\usage{
tennis_rankings_elo(tour = NULL, surface = NULL, limit = NULL, page = NULL, cursor =
  NULL, max = NULL)
}
\arguments{
  \item{tour}{\code{men} or \code{women}.}
  \item{surface}{\code{hard}, \code{clay}, \code{grass} or \code{carpet}.}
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

Endpoint: \code{GET /v1/elo}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
