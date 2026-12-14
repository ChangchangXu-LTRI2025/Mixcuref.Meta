\name{mc_spec}
\alias{mc_spec}
\title{Specify a mixture cure model}
\usage{
mc_spec(
  incidence,
  latency,
  data,
  time = "time",
  status = "status",
  engine = c("mixcuref", "ClipMixcure", "mixcuref.cr"),
  ...
)
}
\arguments{
  \item{incidence}{A formula for the cure probability (incidence) component.}

  \item{latency}{A formula for the event time among susceptible individuals
  (latency component).}

  \item{data}{A \code{data.frame} containing the response and covariates.
  For multiple imputation with the \code{"ClipMixcure"} engine, the
  specification can contain a \code{mids} object from the \pkg{mice} package.}

  \item{time}{A character string naming the follow-up time variable.}

  \item{status}{A character string naming the event indicator. Use
  \code{1} for an event and \code{0} for censoring.}

  \item{engine}{The fitting engine. Choose \code{"mixcuref"} for mixture cure
  estimation, \code{"ClipMixcure"} for multiple-imputation workflows, or
  \code{"mixcuref.cr"} for joint confidence regions. The default is
  \code{"mixcuref"}.}

  \item{...}{Additional values stored in the \code{extras} element of the
  specification. Pass fitting options in the \code{control} argument of
  \code{\link{mc_fit}}.}
}
\description{
Describes the formulas, analysis data, response column names, and engine for
a mixture cure model fitted with \code{\link{mc_fit}}.
}
\value{
A list of class \code{"mc_spec"} with elements \code{incidence},
\code{latency}, \code{data}, \code{time}, \code{status}, \code{engine}, and
\code{extras}.
}
\note{
The constructor is unavailable in this source version. The usage and example
show its intended interface. The \code{mc_spec} class is accepted by
\code{\link{mc_fit}}.
}
\seealso{
  \code{\link{mc_fit}},
  \code{vignette("mixcure-meta", package = "Mixcuref.Meta")}
}
\examples{
\dontrun{
dat <- data.frame(
  time = c(2, 5, 7, 10),
  status = c(1L, 0L, 1L, 0L),
  marker = c(0, 1, 1, 0)
)

spec <- mc_spec(incidence = ~ marker, latency = ~ marker, data = dat)
spec$engine
}
}
