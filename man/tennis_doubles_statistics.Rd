\name{tennis_doubles_statistics}
\alias{tennis_doubles_statistics}
\title{Each pair's serve and return figures, where the match has them}
\description{
Each pair's serve and return figures, where the match has them.
}
\usage{
tennis_doubles_statistics(match_id)
}
\arguments{
  \item{match_id}{a match id, such as \code{mt_9e5aq213}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://tennisdatabaseapi.com/pricing}

Endpoint: \code{GET /v1/doubles/matches/\{id\}/statistics}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
