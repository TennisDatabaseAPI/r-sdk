\name{tennis_matches_get}
\alias{tennis_matches_get}
\title{One match in full, with statistics, prices, court, weather and every point}
\description{
One match in full, with statistics, prices, court, weather and every point.
}
\usage{
tennis_matches_get(match_id)
}
\arguments{
  \item{match_id}{a match id, such as \code{mt_9e5aq213}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/matches/\{id\}}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
