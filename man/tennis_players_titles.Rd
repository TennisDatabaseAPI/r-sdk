\name{tennis_players_titles}
\alias{tennis_players_titles}
\title{Every final won and lost, by level}
\description{
Every final won and lost, by level.
}
\usage{
tennis_players_titles(player_id, tier = NULL)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_f560sfd7}.}
  \item{tier}{the level: \code{slam}, \code{tour}, \code{challenger}, \code{itf}, \code{utr}, \code{team} or \code{other}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/players/\{id\}/titles}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
