\name{tennis_matches_live_match}
\alias{tennis_matches_live_match}
\title{One match in play, point by point}
\description{
One match in play, point by point. \code{live_id} is the \code{lv_} id from \code{tennis_matches_live()}.
}
\usage{
tennis_matches_live_match(live_id)
}
\arguments{
  \item{live_id}{the \code{lv_} id of a match in play.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://tennisdatabaseapi.com/pricing}

Endpoint: \code{GET /v1/live/\{id\}}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
