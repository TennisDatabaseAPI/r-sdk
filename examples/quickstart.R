# Yesterday's tennis results, tournament by tournament. Works on the free key.
#
# Run: TENNIS_API_KEY=... Rscript examples/quickstart.R
library(tennisdatabaseapi)

results <- tennis_matches_yesterday(max = Inf)
if (!nrow(results)) stop("No matches were finished yesterday.", call. = FALSE)
for (event in split(results, results$tournament.name)) {
  cat("\n", event$tournament.name[1], "\n", sep = "")
  cat(sprintf("  %-24s beat %-24s %s\n", event$winner.name, event$loser.name, event$score), sep = "")
}
