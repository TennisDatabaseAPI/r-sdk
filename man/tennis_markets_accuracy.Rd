\name{tennis_markets_accuracy}
\alias{tennis_markets_accuracy}
\title{How often the closing favourite won, by price, level, surface and season}
\description{
How often the closing favourite won, by price, level, surface and season.
}
\usage{
tennis_markets_accuracy()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/markets/accuracy}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
