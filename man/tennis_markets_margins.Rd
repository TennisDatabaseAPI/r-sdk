\name{tennis_markets_margins}
\alias{tennis_markets_margins}
\title{Each bookmaker's average margin since the start of last year}
\description{
Each bookmaker's average margin since the start of last year.
}
\usage{
tennis_markets_margins()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://tennisdatabaseapi.com/pricing}

Endpoint: \code{GET /v1/markets/margins}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
