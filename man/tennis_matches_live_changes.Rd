\name{tennis_matches_live_changes}
\alias{tennis_matches_live_changes}
\title{Only what is new in live matches}
\description{
Only what is new in live matches: each point, game and set. Pass the last answer's \code{meta(x)$next_cursor} as \code{since} to get what came after it.
}
\usage{
tennis_matches_live_changes(since = NULL, match = NULL, player = NULL, tour = NULL, tier
  = NULL, per_page = NULL)
}
\arguments{
  \item{since}{a time in UTC, or for live changes the cursor of the last answer.}
  \item{match}{a match id.}
  \item{player}{a player id.}
  \item{tour}{\code{men} or \code{women}.}
  \item{tier}{the level: \code{slam}, \code{tour}, \code{challenger}, \code{itf}, \code{utr}, \code{team} or \code{other}.}
  \item{per_page}{rows a page, up to 50.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://tennisdatabaseapi.com/pricing}

Endpoint: \code{GET /v1/live/changes}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
