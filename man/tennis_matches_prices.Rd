\name{tennis_matches_prices}
\alias{tennis_matches_prices}
\title{Closing and opening prices, and the games, sets and score markets}
\description{
Closing and opening prices, and the games, sets and score markets.
}
\usage{
tennis_matches_prices(match_id)
}
\arguments{
  \item{match_id}{a match id, such as \code{mt_9e5aq213}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/matches/\{id\}/odds}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
