\name{tennis_tournaments_draw}
\alias{tennis_tournaments_draw}
\title{One season round by round, with seeds and entry}
\description{
One season round by round, with seeds and entry.
}
\usage{
tennis_tournaments_draw(tournament_id, season)
}
\arguments{
  \item{tournament_id}{a tournament id, such as \code{tn_1d50xrzv}.}
  \item{season}{a year, such as 2026.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://tennisdatabaseapi.com/pricing}

Endpoint: \code{GET /v1/tournaments/\{id\}/\{season\}/draw}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
