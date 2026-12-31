# How often the closing favourite won, against the chance the price gave. Works on the free key.
#
# Run: TENNIS_API_KEY=... Rscript examples/favourites.R
library(tennisdatabaseapi)

prices <- tennis_markets_accuracy()
bands <- prices$by_price
cat(format(prices$matches, big.mark = ","), "matches. The favourite won", paste0(prices$favourite_won_pct, "%.\n\n"))
print(data.frame(
  chance_given = paste0(bands$fair_chance_from_pct, " to ", bands$fair_chance_to_pct, "%"),
  matches = bands$matches,
  won = paste0(bands$favourite_won_pct, "%")
), row.names = FALSE)
