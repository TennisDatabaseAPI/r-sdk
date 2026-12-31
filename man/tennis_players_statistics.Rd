\name{tennis_players_statistics}
\alias{tennis_players_statistics}
\title{Serve and return figures over many matches, beside those of the opponents}
\description{
Serve and return figures over many matches, beside those of the opponents. \code{surface} is \code{hard}, \code{clay}, \code{grass} or \code{carpet}. \code{last_n} keeps to the latest matches, and \code{before_match} to those completed before one started.
}
\usage{
tennis_players_statistics(player_id, season = NULL, surface = NULL, from = NULL, to =
  NULL, tier = NULL, round = NULL, opponent = NULL, opponent_rank_max = NULL, result =
  NULL, status = NULL, before_match = NULL, last_n = NULL)
}
\arguments{
  \item{player_id}{a player id, such as \code{pl_f560sfd7}.}
  \item{season}{a year, such as 2026.}
  \item{surface}{\code{hard}, \code{clay}, \code{grass} or \code{carpet}.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{tier}{the level: \code{slam}, \code{tour}, \code{challenger}, \code{itf}, \code{utr}, \code{team} or \code{other}.}
  \item{round}{a round, such as \code{final}.}
  \item{opponent}{a player id.}
  \item{opponent_rank_max}{keep to opponents ranked this high or higher that day.}
  \item{result}{\code{won} or \code{lost}.}
  \item{status}{keep to matches with this status.}
  \item{before_match}{a match id: only matches completed before it started.}
  \item{last_n}{keep to this many of the latest matches.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://tennisdatabaseapi.com/pricing}

Endpoint: \code{GET /v1/players/\{id\}/statistics}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
