\name{tennis_matches_on_day}
\alias{tennis_matches_on_day}
\title{Every singles match of a day, with scores and closing prices}
\description{
Every singles match of a day, with scores and closing prices. \code{date} can also be \code{today} or \code{yesterday}, and is today when left out. \code{from} and \code{to} read a range instead, up to 366 days.
}
\usage{
tennis_matches_on_day(date = NULL, tour = NULL, tier = NULL, tournament = NULL, from =
  NULL, to = NULL, has_points = NULL, has_statistics = NULL, limit = NULL, page = NULL,
  cursor = NULL, max = NULL)
}
\arguments{
  \item{date}{a day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{tour}{\code{men} or \code{women}.}
  \item{tier}{the level: \code{slam}, \code{tour}, \code{challenger}, \code{itf}, \code{utr}, \code{team} or \code{other}.}
  \item{tournament}{a tournament id.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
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
A free key opens this call, for the days it reads.

Endpoint: \code{GET /v1/matches}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
