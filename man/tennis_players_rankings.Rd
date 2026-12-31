\name{tennis_players_rankings}
\alias{tennis_players_rankings}
\title{Ranking and points week by week, newest first}
\description{
Ranking and points week by week, newest first. Use \code{max} for more weeks.
}
\usage{
tennis_players_rankings(player_id, from = NULL, to = NULL, limit = NULL, page = NULL,
  cursor = NULL, max = NULL)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_f560sfd7}.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{limit}{rows a page, up to 50.}
  \item{page}{which page.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://tennisdatabaseapi.com/pricing}

Endpoint: \code{GET /v1/players/\{id\}/rankings}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
