\name{tennis_get}
\alias{tennis_get}
\title{Ask for any path of the API}
\description{
What every other function here uses. Names in braces in the path are filled from \code{params}.
}
\usage{
tennis_get(path, params = list(), max = NULL)
}
\arguments{
  \item{path}{the path, from \code{/v1} on.}
  \item{params}{a named list. \code{NULL} items are not sent.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame, or a named list where the answer is a single record.
}
\examples{
\dontrun{
tennis_get("/v1/players/{id}/seasons", list(id = "pl_f560sfd7"))
}
}
