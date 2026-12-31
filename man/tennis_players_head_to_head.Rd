\name{tennis_players_head_to_head}
\alias{tennis_players_head_to_head}
\title{Every meeting of two players}
\description{
Every meeting of two players. \code{meta(x)$wins} has the count for each.
}
\usage{
tennis_players_head_to_head(player_id, opponent_id, limit = NULL, page = NULL, cursor =
  NULL, max = NULL)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_f560sfd7}.}
  \item{opponent_id}{the other player's id.}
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

Endpoint: \code{GET /v1/h2h/\{a\}/\{b\}}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
