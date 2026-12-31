\name{tennis_account_usage}
\alias{tennis_account_usage}
\title{Your plan, calls used, limits and the dates it reads}
\description{
Your plan, calls used, limits and the dates it reads. Not counted as a call.
}
\usage{
tennis_account_usage()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/usage}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
