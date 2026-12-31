\name{tennis_doubles_pair}
\alias{tennis_doubles_pair}
\title{A pair's record together}
\description{
A pair's record together. Their matches come newest first; use \code{max} for more of them.
}
\usage{
tennis_doubles_pair(pair_id, limit = NULL, page = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{pair_id}{a pair id, such as \code{dp_r4vnf0ew}.}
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

Endpoint: \code{GET /v1/doubles/pairs/\{id\}}. Documentation: \url{https://tennisdatabaseapi.com/documentation}
}
