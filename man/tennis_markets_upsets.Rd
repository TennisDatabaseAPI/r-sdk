\name{tennis_markets_upsets}
\alias{tennis_markets_upsets}
\title{The biggest upsets at Grand Slam and tour level, by closing price}
\description{
The biggest upsets at Grand Slam and tour level, by closing price.
}
\usage{
tennis_markets_upsets()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/markets/upsets}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
