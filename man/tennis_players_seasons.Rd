\name{tennis_players_seasons}
\alias{tennis_players_seasons}
\title{Won and lost by season, and by surface within each}
\description{
Won and lost by season, and by surface within each.
}
\usage{
tennis_players_seasons(player_id)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_f560sfd7}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/players/\{id\}/seasons}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
