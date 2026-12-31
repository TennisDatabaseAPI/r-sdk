\name{tennis_players_matches}
\alias{tennis_players_matches}
\title{A player's matches, newest first}
\description{
A player's matches, newest first. \code{result} is \code{won} or \code{lost}, and \code{opponent_rank_max = 10} keeps to opponents ranked in the top ten that day.
}
\usage{
tennis_players_matches(player_id, season = NULL, from = NULL, to = NULL, surface = NULL,
  tier = NULL, round = NULL, opponent = NULL, opponent_rank_max = NULL, result = NULL,
  status = NULL, has_points = NULL, has_statistics = NULL, limit = NULL, page = NULL,
  cursor = NULL, max = NULL)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_f560sfd7}.}
  \item{season}{a year, such as 2026.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{surface}{\code{hard}, \code{clay}, \code{grass} or \code{carpet}.}
  \item{tier}{the level: \code{slam}, \code{tour}, \code{challenger}, \code{itf}, \code{utr}, \code{team} or \code{other}.}
  \item{round}{a round, such as \code{final}.}
  \item{opponent}{a player id.}
  \item{opponent_rank_max}{keep to opponents ranked this high or higher that day.}
  \item{result}{\code{won} or \code{lost}.}
  \item{status}{keep to matches with this status.}
  \item{has_points}{\code{TRUE} for matches held point by point only.}
  \item{has_statistics}{\code{TRUE} for matches with statistics only.}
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

Endpoint: \code{GET /v1/players/\{id\}/matches}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
