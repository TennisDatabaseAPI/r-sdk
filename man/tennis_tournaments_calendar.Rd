\name{tennis_tournaments_calendar}
\alias{tennis_tournaments_calendar}
\title{The events played in the week of a date, this week when left out}
\description{
The events played in the week of a date, this week when left out. \code{season}, or \code{from} and \code{to}, read further.
}
\usage{
tennis_tournaments_calendar(date = NULL, tour = NULL, tier = NULL, season = NULL, from =
  NULL, to = NULL, surface = NULL, limit = NULL, page = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{date}{a day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{tour}{\code{men} or \code{women}.}
  \item{tier}{the level: \code{slam}, \code{tour}, \code{challenger}, \code{itf}, \code{utr}, \code{team} or \code{other}.}
  \item{season}{a year, such as 2026.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{surface}{\code{hard}, \code{clay}, \code{grass} or \code{carpet}.}
  \item{limit}{rows a page, up to 50.}
  \item{page}{which page.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/calendar}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
