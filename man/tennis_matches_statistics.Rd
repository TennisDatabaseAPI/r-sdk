\name{tennis_matches_statistics}
\alias{tennis_matches_statistics}
\title{Serve and return figures for the match and each set}
\description{
Serve and return figures for the match and each set.
}
\usage{
tennis_matches_statistics(match_id)
}
\arguments{
  \item{match_id}{a match id, such as \code{mt_9e5aq213}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/matches/\{id\}/statistics}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
