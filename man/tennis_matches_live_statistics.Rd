\name{tennis_matches_live_statistics}
\alias{tennis_matches_live_statistics}
\title{Running serve and return figures of a match in play}
\description{
Running serve and return figures of a match in play. \code{period} is \code{match}, \code{set_1} to \code{set_5} or \code{current_set}.
}
\usage{
tennis_matches_live_statistics(live_id, period = NULL)
}
\arguments{
  \item{live_id}{the \code{lv_} id of a match in play.}
  \item{period}{\code{match}, \code{set_1} to \code{set_5}, or \code{current_set}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://tennisdatabaseapi.com/pricing}

Endpoint: \code{GET /v1/live/\{id\}/statistics}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
