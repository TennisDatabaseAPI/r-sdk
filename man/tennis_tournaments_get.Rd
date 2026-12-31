\name{tennis_tournaments_get}
\alias{tennis_tournaments_get}
\title{A tournament and every season held}
\description{
A tournament and every season held.
}
\usage{
tennis_tournaments_get(tournament_id)
}
\arguments{
  \item{tournament_id}{a tournament id, such as \code{tn_1d50xrzv}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/tournaments/\{id\}}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
