\name{tennis_players_head_to_head_statistics}
\alias{tennis_players_head_to_head_statistics}
\title{Two players' serve and return figures added up over their matches against each other}
\description{
Two players' serve and return figures added up over their matches against each other.
}
\usage{
tennis_players_head_to_head_statistics(player_id, opponent_id, surface = NULL, season =
  NULL, tier = NULL)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_f560sfd7}.}
  \item{opponent_id}{the other player's id.}
  \item{surface}{\code{hard}, \code{clay}, \code{grass} or \code{carpet}.}
  \item{season}{a year, such as 2026.}
  \item{tier}{the level: \code{slam}, \code{tour}, \code{challenger}, \code{itf}, \code{utr}, \code{team} or \code{other}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://tennisdatabaseapi.com/pricing}

Endpoint: \code{GET /v1/h2h/\{a\}/\{b\}/statistics}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
