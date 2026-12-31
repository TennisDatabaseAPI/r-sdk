\name{tennis_players_season_statistics}
\alias{tennis_players_season_statistics}
\title{Serve and return figures season by season, beside those of the opponents}
\description{
Serve and return figures season by season, beside those of the opponents.
}
\usage{
tennis_players_season_statistics(player_id, from_season = NULL, to_season = NULL,
  surface = NULL)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_f560sfd7}.}
  \item{from_season}{the first year.}
  \item{to_season}{the last year.}
  \item{surface}{\code{hard}, \code{clay}, \code{grass} or \code{carpet}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://tennisdatabaseapi.com/pricing}

Endpoint: \code{GET /v1/players/\{id\}/statistics/seasons}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
