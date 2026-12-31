\name{tennisdatabaseapi-package}
\alias{tennisdatabaseapi-package}
\alias{tennisdatabaseapi}
\docType{package}
\title{The Tennis Database API from R}
\description{
One function for each call of the Tennis Database API. Lists come back as data frames, ready to study.
}
\details{
Get a free key at \url{https://tennisdatabaseapi.com/documentation/quick-start}, then use \code{\link{tennis_key}} or set \code{TENNIS_API_KEY} in your \code{.Renviron} file.
The documentation shows the fields of each answer: \url{https://tennisdatabaseapi.com/documentation}
}
\examples{
\dontrun{
tennis_key("your key")
tennis_matches_yesterday(tour = "women")
}
}
\keyword{package}
