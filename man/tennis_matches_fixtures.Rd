\name{tennis_matches_fixtures}
\alias{tennis_matches_fixtures}
\title{Matches under way and up to two days ahead, with start time, rankings and Elo}
\description{
Matches under way and up to two days ahead, with start time, rankings and Elo. \code{include} is \code{bookmakers}, \code{markets} or both with a comma between.
}
\usage{
tennis_matches_fixtures(tour = NULL, tier = NULL, tournament = NULL, player = NULL,
  include = NULL, limit = NULL, page = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{tour}{\code{men} or \code{women}.}
  \item{tier}{the level: \code{slam}, \code{tour}, \code{challenger}, \code{itf}, \code{utr}, \code{team} or \code{other}.}
  \item{tournament}{a tournament id.}
  \item{player}{a player id.}
  \item{include}{\code{bookmakers}, \code{markets}, or both as \code{c("bookmakers", "markets")}.}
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

Endpoint: \code{GET /v1/fixtures}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
