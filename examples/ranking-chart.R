# Several players' rankings on one chart, saved as rankings.png. Needs a paid plan.
#
# Run: TENNIS_API_KEY=... Rscript examples/ranking-chart.R pl_f560sfd7 pl_3vde2gfg
library(tennisdatabaseapi)

ids <- commandArgs(trailingOnly = TRUE)
if (!length(ids)) ids <- c("pl_f560sfd7", "pl_3vde2gfg")
players <- lapply(ids, function(id) tennis_players_rankings(id, from = Sys.Date() - 3 * 365, max = Inf))
weeks <- lapply(players, function(p) data.frame(week = as.Date(p$weeks$week), rank = p$weeks$rank))
names <- vapply(players, function(p) p$player$name, "")

every <- do.call(rbind, weeks)
png("rankings.png", width = 1200, height = 700, res = 130)
plot(range(every$week), rev(range(every$rank)), type = "n", ylim = rev(range(every$rank)), xlab = "", ylab = "Ranking")
for (n in seq_along(weeks)) lines(weeks[[n]], type = "s", col = n + 1, lwd = 2)
legend("bottomright", names, col = seq_along(names) + 1, lwd = 2, bty = "n")
invisible(dev.off())
cat("Saved rankings.png:", paste(names, collapse = ", "), "\n")
