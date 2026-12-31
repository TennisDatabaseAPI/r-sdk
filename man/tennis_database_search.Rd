\name{tennis_database_search}
\alias{tennis_database_search}
\title{Players and tournaments together, by at least 2 letters of a name}
\description{
Players and tournaments together, by at least 2 letters of a name.
}
\usage{
tennis_database_search(q)
}
\arguments{
  \item{q}{at least 2 letters of a name.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/search}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
