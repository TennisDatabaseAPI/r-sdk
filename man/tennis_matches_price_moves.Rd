\name{tennis_matches_price_moves}
\alias{tennis_matches_price_moves}
\title{Each change of the match price before the start, timed}
\description{
Each change of the match price before the start, timed.
}
\usage{
tennis_matches_price_moves(match_id)
}
\arguments{
  \item{match_id}{a match id, such as \code{mt_9e5aq213}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/matches/\{id\}/moves}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
