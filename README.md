# Tennis Database API: R client

The official R client for the [Tennis Database API](https://tennisdatabaseapi.com): tennis results back to 1877 for men and women, live scores, fixtures, rankings, Elo, serve and return statistics, point by point, draws, head to head and closing prices.

[Website](https://tennisdatabaseapi.com) · [Documentation](https://tennisdatabaseapi.com/documentation) · [Get a free key](https://tennisdatabaseapi.com/documentation/quick-start) · [Plans](https://tennisdatabaseapi.com/pricing) · [Support](https://tennisdatabaseapi.com/support)

```r
library(tennisdatabaseapi)

tennis_key("your key")
results <- tennis_matches_yesterday(max = Inf)
results[, c("winner.name", "loser.name", "score", "tournament.name")]
```

That runs on the free key.

## Contents

- [What the data covers](#what-the-data-covers)
- [Install](#install)
- [Quick start](#quick-start)
- [What the free key opens](#what-the-free-key-opens)
- [Recipes](#recipes): [find a player](#find-a-player) · [head to head](#head-to-head) · [serve and return statistics](#serve-and-return-statistics) · [rankings and Elo](#rankings-and-elo) · [a Grand Slam draw](#a-grand-slam-draw) · [fixtures and live scores](#fixtures-and-live-scores) · [point by point](#point-by-point) · [count and chart](#count-and-chart)
- [Every endpoint](#every-endpoint)
- [Paging](#paging)
- [Errors](#errors)
- [Limits and retries](#limits-and-retries)
- [Settings](#settings)
- [Questions](#questions)

## What the data covers

| | |
|---|---|
| **Results** | More than 2.3 million matches from 1877 to today, from Grand Slams and tour events to challengers and ITF tournaments, singles and doubles |
| **Statistics** | Aces, double faults, first serve, break points, points won on serve and return and more, for the match and each set |
| **Point by point** | Every game in order, with who served, breaks, break points and set points |
| **Players** | Profiles, records by season and surface, titles, and head to head |
| **Rankings** | The lists now and by week, men from 1973 and women from 2003, and an Elo rating before every match |
| **Tournaments** | Every season held, with its matches, draw and champions |
| **Closing prices** | The market's closing and opening prices for matches already played, and how often the favourite won |
| **Now** | Fixtures up to two days ahead, and live scores read every 15 seconds |

Older and lower-level matches have fewer details than recent tour matches. The [coverage page](https://tennisdatabaseapi.com/coverage) counts what is held, season by season.

## Install

```r
install.packages("remotes")
remotes::install_github("TennisDatabaseAPI/r-sdk")
```

R 4.0 or newer. It uses [curl](https://cran.r-project.org/package=curl) and [jsonlite](https://cran.r-project.org/package=jsonlite), and nothing else.

## Quick start

1. Get a [free key](https://tennisdatabaseapi.com/documentation/quick-start). No card is needed.
2. Give it once in each session with `tennis_key("your key")`, or keep it as `TENNIS_API_KEY` in your `.Renviron` file.
3. Ask for something:

```r
library(tennisdatabaseapi)

women <- tennis_matches_on_day("yesterday", tour = "women", max = Inf)
table(women$tournament.surface)
```

Lists come back as data frames. What the API nests is laid flat, so the winner's name is the column `winner.name`. A single record comes back as a named list:

```r
player <- tennis_players_get("pl_f560sfd7")
player$full_name                    # "Zverev Alexander"
player$record$all$won               # matches won
meta(player)                        # paging and notes, and what your plan left out
tennis_limits()$quota_remaining     # calls left
```

Every function has its own help page, such as `?tennis_players_matches`. What a call must have goes first, and everything else is an argument with the API's own name. Dates can be text or a `Date`.

There are more ready-to-run scripts in [`examples/`](examples).

## What the free key opens

26 of the 46 endpoints here, marked **Free** in [the table below](#every-endpoint), at 10 calls a minute and 50 a day. Matches on it run from yesterday to two days ahead. Rankings, Elo, player profiles, titles and champions are open too.

A call your plan does not reach is an error of the class `tennis_upgrade_required`, and says which plan opens it. A single field your plan does not include is still there, as `NA`, and `meta(x)$held_back` says so.

## Recipes

### Find a player

```r
found <- tennis_players_search("zverev", tour = "men")
found[, c("id", "full_name", "country", "ranking.current")]
```

Every list and match gives the same `id`, so you only look it up once.

### Head to head

```r
meetings <- tennis_players_head_to_head("pl_f560sfd7", "pl_3vde2gfg", max = Inf)
unlist(meta(meetings)$wins)
meetings[, c("date", "tournament.name", "winner.name", "score")]
```

### Serve and return statistics

```r
# One match, or one set of it
stats <- tennis_matches_statistics("mt_9e5aq213")$stats
unlist(stats$match$aces)
unlist(stats$set_1$break_points_won)

# A player's season on one surface, beside the opponents
clay <- tennis_players_statistics("pl_f560sfd7", season = 2026, surface = "clay")
clay$stats$service_games_won$player$pct
clay$stats$service_games_won$opponents$pct

# Season by season
years <- tennis_players_season_statistics("pl_f560sfd7", from_season = 2020)$seasons
years[, c("season", "matches_played", "stats.aces.player.per_match")]
```

### Rankings and Elo

```r
tennis_rankings_current("women", limit = 10)[, c("rank", "player.name", "elo")]

then <- tennis_rankings_on_date("2015-06-01", "men")            # the list of that week
clay <- tennis_rankings_elo("women", surface = "clay")          # the best on clay

# A ranking, week by week, as a chart
weeks <- tennis_players_rankings("pl_f560sfd7", from = "2024-01-01", max = Inf)$weeks
plot(as.Date(weeks$week), weeks$rank, type = "s", ylim = rev(range(weeks$rank)), xlab = "", ylab = "Ranking")
```

### A Grand Slam draw

```r
draw <- tennis_tournaments_draw("tn_1d50xrzv", 2026)              # the men's US Open
data.frame(round = draw$rounds$round, matches = sapply(draw$rounds$matches, nrow))

finals <- tennis_tournaments_champions("tn_1d50xrzv")$champions
head(finals[, c("season", "champion.name", "score")], 10)
```

`tennis_tournaments_search("wimbledon")` finds the ids. The men's and women's events have one each.

### Fixtures and live scores

```r
ahead <- tennis_matches_fixtures(tier = "tour", max = Inf)
ahead[, c("start_time", "player_1.player.name", "player_2.player.name")]

now <- tennis_matches_live()
now[, c("id", "score", "age_seconds")]
```

When nothing matches, you get an empty data frame. Check `nrow()` before you pick columns.

### Point by point

```r
games <- tennis_matches_points("mt_9e5aq213")$games
games[, c("set", "game", "server", "break")]
games$points[[1]]                   # the score after each point of the first game
```

### Count and chart

```r
# One player's year: the share of matches won on each surface
year <- tennis_players_matches("pl_f560sfd7", season = 2026, max = Inf)
year$won <- year$winner.id == "pl_f560sfd7"
aggregate(won ~ tournament.surface, data = year, FUN = mean)

# Did the favourite win more often on some surfaces?
prices <- tennis_markets_accuracy()
barplot(prices$by_surface$favourite_won_pct, names.arg = prices$by_surface$surface, ylab = "Favourite won, %")
```

## Every endpoint

Each endpoint links to its own page in the documentation, with every parameter. **Paid** is any paid plan, **Live** a plan with live scores.

### Matches, results and live scores

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `tennis_matches_on_day()` | [`GET /v1/matches`](https://tennisdatabaseapi.com/documentation/endpoints/matches) | Every singles match of a day, with scores and closing prices | Free |
| `tennis_matches_yesterday()` | [`GET /v1/results/yesterday`](https://tennisdatabaseapi.com/documentation/endpoints/results-yesterday) | Yesterday's results | Free |
| `tennis_matches_fixtures()` | [`GET /v1/fixtures`](https://tennisdatabaseapi.com/documentation/endpoints/fixtures) | Matches under way and up to two days ahead, with start time, rankings and Elo | Free |
| `tennis_matches_live()` | [`GET /v1/live`](https://tennisdatabaseapi.com/documentation/endpoints/live) | Singles matches in play, read every 15 seconds, and those just finished | Live |
| `tennis_matches_live_match()` | [`GET /v1/live/{id}`](https://tennisdatabaseapi.com/documentation/endpoints/live-match) | One match in play, point by point | Live |
| `tennis_matches_live_statistics()` | [`GET /v1/live/{id}/statistics`](https://tennisdatabaseapi.com/documentation/endpoints/live-statistics) | Running serve and return figures of a match in play | Live |
| `tennis_matches_live_changes()` | [`GET /v1/live/changes`](https://tennisdatabaseapi.com/documentation/endpoints/live-changes) | Only what is new in live matches since the last call: each point, game and set | Live |
| `tennis_matches_get()` | [`GET /v1/matches/{id}`](https://tennisdatabaseapi.com/documentation/endpoints/match) | One match in full, with statistics, prices, court, weather and every point | Free |
| `tennis_matches_statistics()` | [`GET /v1/matches/{id}/statistics`](https://tennisdatabaseapi.com/documentation/endpoints/match-statistics) | Serve and return figures for the match and each set | Free |
| `tennis_matches_points()` | [`GET /v1/matches/{id}/points`](https://tennisdatabaseapi.com/documentation/endpoints/match-points) | Every game and point, with who served and who broke | Free |
| `tennis_matches_prices()` | [`GET /v1/matches/{id}/odds`](https://tennisdatabaseapi.com/documentation/endpoints/match-odds) | Closing and opening prices, and the games, sets and score markets | Free |
| `tennis_matches_price_moves()` | [`GET /v1/matches/{id}/moves`](https://tennisdatabaseapi.com/documentation/endpoints/match-moves) | Each change of the match price before the start, timed | Free |

### Players

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `tennis_players_search()` | [`GET /v1/players`](https://tennisdatabaseapi.com/documentation/endpoints/players) | Find players by at least 3 letters of a name | Free |
| `tennis_players_get()` | [`GET /v1/players/{id}`](https://tennisdatabaseapi.com/documentation/endpoints/player) | A player's profile, with wins and losses by surface | Free |
| `tennis_players_matches()` | [`GET /v1/players/{id}/matches`](https://tennisdatabaseapi.com/documentation/endpoints/player-matches) | A player's matches, newest first | Paid |
| `tennis_players_seasons()` | [`GET /v1/players/{id}/seasons`](https://tennisdatabaseapi.com/documentation/endpoints/player-seasons) | Won and lost by season, and by surface within each | Free |
| `tennis_players_statistics()` | [`GET /v1/players/{id}/statistics`](https://tennisdatabaseapi.com/documentation/endpoints/player-statistics) | Serve and return figures over many matches, beside those of the opponents | Paid |
| `tennis_players_season_statistics()` | [`GET /v1/players/{id}/statistics/seasons`](https://tennisdatabaseapi.com/documentation/endpoints/player-statistics-seasons) | Serve and return figures season by season, beside those of the opponents | Paid |
| `tennis_players_titles()` | [`GET /v1/players/{id}/titles`](https://tennisdatabaseapi.com/documentation/endpoints/player-titles) | Every final won and lost, by level | Free |
| `tennis_players_rankings()` | [`GET /v1/players/{id}/rankings`](https://tennisdatabaseapi.com/documentation/endpoints/player-rankings) | Ranking and points week by week, newest first | Paid |
| `tennis_players_elo()` | [`GET /v1/players/{id}/elo`](https://tennisdatabaseapi.com/documentation/endpoints/player-elo) | The Elo rating now, and before every match | Paid |
| `tennis_players_head_to_head()` | [`GET /v1/h2h/{a}/{b}`](https://tennisdatabaseapi.com/documentation/endpoints/h2h) | Every meeting of two players | Paid |
| `tennis_players_head_to_head_statistics()` | [`GET /v1/h2h/{a}/{b}/statistics`](https://tennisdatabaseapi.com/documentation/endpoints/h2h-statistics) | Two players' serve and return figures over their matches against each other | Paid |

### Rankings and Elo

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `tennis_rankings_current()` | [`GET /v1/rankings`](https://tennisdatabaseapi.com/documentation/endpoints/rankings) | The singles rankings now, with each player's highest ranking and Elo | Free |
| `tennis_rankings_on_date()` | [`GET /v1/rankings/{date}`](https://tennisdatabaseapi.com/documentation/endpoints/rankings-date) | The list of the week of a date, men from 1973 and women from 2003 | Paid |
| `tennis_rankings_elo()` | [`GET /v1/elo`](https://tennisdatabaseapi.com/documentation/endpoints/elo) | The players Elo rates highest, overall or on one surface | Free |

### Tournaments

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `tennis_tournaments_search()` | [`GET /v1/tournaments`](https://tennisdatabaseapi.com/documentation/endpoints/tournaments) | Tournaments by name, tour or tier | Free |
| `tennis_tournaments_get()` | [`GET /v1/tournaments/{id}`](https://tennisdatabaseapi.com/documentation/endpoints/tournament) | A tournament and every season held | Free |
| `tennis_tournaments_champions()` | [`GET /v1/tournaments/{id}/champions`](https://tennisdatabaseapi.com/documentation/endpoints/tournament-champions) | The final of every season, and who has won it most | Free |
| `tennis_tournaments_season()` | [`GET /v1/tournaments/{id}/{season}`](https://tennisdatabaseapi.com/documentation/endpoints/tournament-season) | Every match of one season | Paid |
| `tennis_tournaments_draw()` | [`GET /v1/tournaments/{id}/{season}/draw`](https://tennisdatabaseapi.com/documentation/endpoints/tournament-draw) | One season round by round, with seeds and entry | Paid |
| `tennis_tournaments_calendar()` | [`GET /v1/calendar`](https://tennisdatabaseapi.com/documentation/endpoints/calendar) | The events played in the week of a date, this week when left out | Free |

### Doubles

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `tennis_doubles_on_day()` | [`GET /v1/doubles`](https://tennisdatabaseapi.com/documentation/endpoints/doubles) | Every doubles match of a day, yesterday when left out, with both pairs and the score | Paid |
| `tennis_doubles_statistics()` | [`GET /v1/doubles/matches/{id}/statistics`](https://tennisdatabaseapi.com/documentation/endpoints/doubles-statistics) | Each pair's serve and return figures, where the match has them | Paid |
| `tennis_doubles_points()` | [`GET /v1/doubles/matches/{id}/points`](https://tennisdatabaseapi.com/documentation/endpoints/doubles-points) | Every game and point, where the match has them | Paid |
| `tennis_doubles_pair()` | [`GET /v1/doubles/pairs/{id}`](https://tennisdatabaseapi.com/documentation/endpoints/doubles-pair) | A pair's record together | Paid |

### Closing prices

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `tennis_markets_accuracy()` | [`GET /v1/markets/accuracy`](https://tennisdatabaseapi.com/documentation/endpoints/markets-accuracy) | How often the closing favourite won, by price, level, surface and season | Free |
| `tennis_markets_upsets()` | [`GET /v1/markets/upsets`](https://tennisdatabaseapi.com/documentation/endpoints/markets-upsets) | The biggest upsets at Grand Slam and tour level, by closing price | Free |
| `tennis_markets_margins()` | [`GET /v1/markets/margins`](https://tennisdatabaseapi.com/documentation/endpoints/markets-margins) | Each bookmaker's average margin since the start of last year | Paid |

### Records

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `tennis_records_all_time()` | [`GET /v1/records`](https://tennisdatabaseapi.com/documentation/endpoints/records) | The most matches won and the most titles, all time | Free |
| `tennis_records_season()` | [`GET /v1/records/{season}`](https://tennisdatabaseapi.com/documentation/endpoints/records-season) | The most matches won and the most titles in one season | Free |

### Search and coverage

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `tennis_database_search()` | [`GET /v1/search`](https://tennisdatabaseapi.com/documentation/endpoints/search) | Players and tournaments together, by at least 2 letters of a name | Free |
| `tennis_database_coverage()` | [`GET /v1/meta/coverage`](https://tennisdatabaseapi.com/documentation/endpoints/coverage) | What is held, season by season | Free |
| `tennis_database_freshness()` | [`GET /v1/freshness`](https://tennisdatabaseapi.com/documentation/endpoints/freshness) | The newest day held of each kind of data | Free |
| `tennis_database_changes()` | [`GET /v1/changes`](https://tennisdatabaseapi.com/documentation/endpoints/changes) | Which matches were added, corrected or removed since a time | Paid |

### Your key

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `tennis_account_usage()` | [`GET /v1/usage`](https://tennisdatabaseapi.com/documentation/endpoints/usage) | Your plan, calls used, limits and the dates it reads | Free |

## Paging

Lists come a page at a time, up to 50 rows each. `max` says how many rows you want in all, and the pages are read and joined for you:

```r
tennis_players_matches("pl_f560sfd7")                # one page
tennis_players_matches("pl_f560sfd7", max = 100)     # the last 100
tennis_players_matches("pl_f560sfd7", max = Inf)     # every match
```

Each page is one call.

## Errors

Every error has the class `tennis_error`, and one more that says what went wrong, so `tryCatch` can tell them apart. Those the API sends also carry `status`, `code` and `docs`, a link that explains it.

| Class | When |
|---|---|
| `tennis_unauthorized` | No key, or one the API does not know |
| `tennis_upgrade_required` | The endpoint or the dates are on a bigger plan, which `plan_needed` names |
| `tennis_not_found` | No such player, match, tournament or pair |
| `tennis_invalid` | A parameter is missing, malformed or unknown; the message names it |
| `tennis_rate_limited` | Too many calls this minute, and the retries ran out |
| `tennis_quota_exceeded` | The day's or month's calls are spent |
| `tennis_server_error` | Something went wrong on the API's side |
| `tennis_no_answer` | No answer came back |

```r
match <- tryCatch(
  tennis_matches_get("mt_9e5aq213"),
  tennis_not_found = function(e) NULL,
  tennis_upgrade_required = function(e) {
    message(conditionMessage(e), " Plan needed: ", e$plan_needed)
    NULL
  }
)
```

The API's own list is on the [errors page](https://tennisdatabaseapi.com/documentation/errors).

## Limits and retries

- Over the minute's limit, the client waits as long as the API asks, then tries again.
- Server errors and lost connections are tried twice more, with a growing wait.
- A spent quota, a bad request or a missing plan is an error at once.
- `tennis_limits()` holds the limits from the last answer, and `tennis_account_usage()` reads them in full without counting as a call.

The limits for each plan are on the [plans page](https://tennisdatabaseapi.com/pricing).

## Settings

```r
options(
  tennis.timeout = 30,            # seconds for one call
  tennis.max_retries = 2,
  tennis.max_retry_delay = 60     # a longer wait is an error instead
)
```

Any path can also be asked for directly: `tennis_get("/v1/players/{id}/seasons", list(id = "pl_f560sfd7"))`.

## Questions

**Is there a free tennis API?** Yes. A [free key](https://tennisdatabaseapi.com/documentation/quick-start) reads yesterday's results, the next two days' fixtures, the rankings, player profiles and champions, with no card.

**Does it have live tennis scores?** Yes, on the plans with live scores, through `tennis_matches_live()`. Each match says how many seconds old its score is.

**Does it cover the men's and the women's game?** Both, from Grand Slams to ITF events. Most calls take `tour = "men"` or `tour = "women"`.

**How far back do results go?** To the first Wimbledon in 1877. Matches with full statistics run mostly from 1991 for men and from 2017 for women.

**Can I use it with the tidyverse?** Yes. Lists are ordinary data frames, so they go straight into dplyr and ggplot2.

**Is there a Python version?** Yes, the [Python client](https://github.com/TennisDatabaseAPI/python-sdk).

**Can an AI assistant use it?** Yes. The API has its own [MCP server](https://tennisdatabaseapi.com/documentation/mcp) for Claude and other assistants.

**Something is wrong or missing.** For the data or your account, use the [support page](https://tennisdatabaseapi.com/support). For this client, open an [issue](https://github.com/TennisDatabaseAPI/r-sdk/issues).

## Licence

The code is MIT licensed, see [LICENSE](LICENSE). The data is under the [API's terms](https://tennisdatabaseapi.com/terms).
