\name{tennis_matches_points}
\alias{tennis_matches_points}
\title{Every game and point, with who served and who broke}
\description{
Every game and point, with who served and who broke.
}
\usage{
tennis_matches_points(match_id)
}
\arguments{
  \item{match_id}{a match id, such as \code{mt_9e5aq213}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/matches/\{id\}/points}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
