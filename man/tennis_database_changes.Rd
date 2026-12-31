\name{tennis_database_changes}
\alias{tennis_database_changes}
\title{Which matches were added}
\description{
Which matches were added, corrected or removed since a time in UTC, the last 24 hours when left out. \code{dataset} is \code{matches}, \code{points}, \code{statistics} or \code{odds}.
}
\usage{
tennis_database_changes(since = NULL, dataset = NULL, tour = NULL, per_page = NULL,
  cursor = NULL, max = NULL)
}
\arguments{
  \item{since}{a time in UTC, or for live changes the cursor of the last answer.}
  \item{dataset}{\code{matches}, \code{points}, \code{statistics} or \code{odds}.}
  \item{tour}{\code{men} or \code{women}.}
  \item{per_page}{rows a page, up to 50.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://tennisdatabaseapi.com/pricing}

Endpoint: \code{GET /v1/changes}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
