\name{tennis_database_freshness}
\alias{tennis_database_freshness}
\title{The newest day held of each kind of data}
\description{
The newest day held of each kind of data. Not counted as a call.
}
\usage{
tennis_database_freshness()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/freshness}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
