\name{tennis_records_all_time}
\alias{tennis_records_all_time}
\title{The most matches won and the most titles, all time}
\description{
The most matches won and the most titles, all time.
}
\usage{
tennis_records_all_time(tour = NULL)
}
\arguments{
  \item{tour}{\code{men} or \code{women}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/records}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
