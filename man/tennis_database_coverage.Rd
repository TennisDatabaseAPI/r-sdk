\name{tennis_database_coverage}
\alias{tennis_database_coverage}
\title{What is held, season by season}
\description{
What is held, season by season.
}
\usage{
tennis_database_coverage(season = NULL, tour = NULL, tier = NULL)
}
\arguments{
  \item{season}{a year, such as 2026.}
  \item{tour}{\code{men} or \code{women}.}
  \item{tier}{the level: \code{slam}, \code{tour}, \code{challenger}, \code{itf}, \code{utr}, \code{team} or \code{other}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/meta/coverage}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
