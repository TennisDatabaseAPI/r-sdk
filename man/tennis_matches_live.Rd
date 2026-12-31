\name{tennis_matches_live}
\alias{tennis_matches_live}
\title{Singles matches in play, read every 15 seconds, and those just finished}
\description{
Singles matches in play, read every 15 seconds, and those just finished. \code{status} is \code{live} or \code{finished}.
}
\usage{
tennis_matches_live(tour = NULL, tier = NULL, tournament = NULL, status = NULL, player =
  NULL, match_id = NULL, limit = NULL, page = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{tour}{\code{men} or \code{women}.}
  \item{tier}{the level: \code{slam}, \code{tour}, \code{challenger}, \code{itf}, \code{utr}, \code{team} or \code{other}.}
  \item{tournament}{a tournament id.}
  \item{status}{keep to matches with this status.}
  \item{player}{a player id.}
  \item{match_id}{a match id, such as \code{mt_9e5aq213}.}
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

Endpoint: \code{GET /v1/live}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
