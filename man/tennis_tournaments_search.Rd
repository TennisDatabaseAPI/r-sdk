\name{tennis_tournaments_search}
\alias{tennis_tournaments_search}
\title{Tournaments by name, tour or tier}
\description{
Tournaments by name, tour or tier.
}
\usage{
tennis_tournaments_search(search = NULL, tour = NULL, tier = NULL, limit = NULL, page =
  NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{search}{part of a name.}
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

Endpoint: \code{GET /v1/tournaments}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
