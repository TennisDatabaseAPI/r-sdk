\name{tennis_records_season}
\alias{tennis_records_season}
\title{The most matches won and the most titles in one season}
\description{
The most matches won and the most titles in one season.
}
\usage{
tennis_records_season(season, tour = NULL)
}
\arguments{
  \item{season}{a year, such as 2026.}
  \item{tour}{\code{men} or \code{women}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/records/\{season\}}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
