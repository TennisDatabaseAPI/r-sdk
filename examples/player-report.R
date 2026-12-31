# A player's record by season, and serve and return figures beside the opponents'. The figures need a paid plan.
#
# Run: TENNIS_API_KEY=... Rscript examples/player-report.R pl_f560sfd7
library(tennisdatabaseapi)

id <- c(commandArgs(trailingOnly = TRUE), "pl_f560sfd7")[1]
player <- tennis_players_get(id)
cat(sprintf("%s, %s. Won %d, lost %d.\n\n", player$full_name, player$country, player$record$all$won, player$record$all$lost))
print(head(tennis_players_seasons(id)$seasons[, c("season", "won", "lost")], 5), row.names = FALSE)

figures <- tennis_players_statistics(id)
one <- function(x) if (is.null(x$pct)) x$per_match else x$pct
table <- data.frame(
  figure = gsub("_", " ", names(figures$stats)),
  player = vapply(figures$stats, function(f) as.numeric(one(f$player)), 0),
  opponents = vapply(figures$stats, function(f) as.numeric(one(f$opponents)), 0)
)
cat("\nOver", figures$matches, "matches. Percent, or the average a match.\n")
print(table, row.names = FALSE)
