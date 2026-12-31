\name{tennis_rankings_on_date}
\alias{tennis_rankings_on_date}
\title{The list of the week of a date, men from 1973 and women from 2003}
\description{
The list of the week of a date, men from 1973 and women from 2003. \code{list} is \code{singles} or, for women, \code{doubles}.
}
\usage{
tennis_rankings_on_date(date, tour = NULL, list = NULL, limit = NULL, page = NULL,
  cursor = NULL, max = NULL)
}
\arguments{
  \item{date}{a day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{tour}{\code{men} or \code{women}.}
  \item{list}{\code{singles} or, for women, \code{doubles}.}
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

Endpoint: \code{GET /v1/rankings/\{date\}}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
