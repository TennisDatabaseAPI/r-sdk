# Every endpoint of the Tennis Database API, one function each. Written by hand once for the Python client, and kept the same here.

# Matches: Results, fixtures, live scores and everything held about one match.

tennis_matches_on_day <- function(date = NULL, tour = NULL, tier = NULL, tournament = NULL, from = NULL, to = NULL,
                                  has_points = NULL, has_statistics = NULL, limit = NULL, page = NULL, cursor = NULL,
                                  max = NULL) {
  tennis_get("/v1/matches", list(date = date, tour = tour, tier = tier, tournament = tournament, from = from, to =
    to, has_points = has_points, has_statistics = has_statistics, limit = limit, page = page, cursor = cursor), max
    = max)
}

tennis_matches_yesterday <- function(tour = NULL, tier = NULL, limit = NULL, page = NULL, cursor = NULL, max = NULL) {
  tennis_get("/v1/results/yesterday", list(tour = tour, tier = tier, limit = limit, page = page, cursor = cursor),
    max = max)
}

tennis_matches_fixtures <- function(tour = NULL, tier = NULL, tournament = NULL, player = NULL, include = NULL, limit
                                    = NULL, page = NULL, cursor = NULL, max = NULL) {
  tennis_get("/v1/fixtures", list(tour = tour, tier = tier, tournament = tournament, player = player, include =
    include, limit = limit, page = page, cursor = cursor), max = max)
}

tennis_matches_live <- function(tour = NULL, tier = NULL, tournament = NULL, status = NULL, player = NULL, match_id =
                                NULL, limit = NULL, page = NULL, cursor = NULL, max = NULL) {
  tennis_get("/v1/live", list(tour = tour, tier = tier, tournament = tournament, status = status, player = player,
    match_id = match_id, limit = limit, page = page, cursor = cursor), max = max)
}

tennis_matches_live_match <- function(live_id) {
  tennis_get("/v1/live/{id}", list(id = live_id))
}

tennis_matches_live_statistics <- function(live_id, period = NULL) {
  tennis_get("/v1/live/{id}/statistics", list(id = live_id, period = period))
}

tennis_matches_live_changes <- function(since = NULL, match = NULL, player = NULL, tour = NULL, tier = NULL, per_page
                                        = NULL) {
  tennis_get("/v1/live/changes", list(since = since, match = match, player = player, tour = tour, tier = tier,
    per_page = per_page))
}

tennis_matches_get <- function(match_id) {
  tennis_get("/v1/matches/{id}", list(id = match_id))
}

tennis_matches_statistics <- function(match_id) {
  tennis_get("/v1/matches/{id}/statistics", list(id = match_id))
}

tennis_matches_points <- function(match_id) {
  tennis_get("/v1/matches/{id}/points", list(id = match_id))
}

tennis_matches_prices <- function(match_id) {
  tennis_get("/v1/matches/{id}/odds", list(id = match_id))
}

tennis_matches_price_moves <- function(match_id) {
  tennis_get("/v1/matches/{id}/moves", list(id = match_id))
}

# Players: Players: search, profiles, results, statistics, titles, rankings and head to head.

tennis_players_search <- function(search, tour = NULL, limit = NULL, page = NULL, cursor = NULL, max = NULL) {
  tennis_get("/v1/players", list(search = search, tour = tour, limit = limit, page = page, cursor = cursor), max =
    max)
}

tennis_players_get <- function(player_id) {
  tennis_get("/v1/players/{id}", list(id = player_id))
}

tennis_players_matches <- function(player_id, season = NULL, from = NULL, to = NULL, surface = NULL, tier = NULL,
                                   round = NULL, opponent = NULL, opponent_rank_max = NULL, result = NULL, status =
                                   NULL, has_points = NULL, has_statistics = NULL, limit = NULL, page = NULL, cursor =
                                   NULL, max = NULL) {
  tennis_get("/v1/players/{id}/matches", list(id = player_id, season = season, from = from, to = to, surface =
    surface, tier = tier, round = round, opponent = opponent, opponent_rank_max = opponent_rank_max, result =
    result, status = status, has_points = has_points, has_statistics = has_statistics, limit = limit, page = page,
    cursor = cursor), max = max)
}

tennis_players_seasons <- function(player_id) {
  tennis_get("/v1/players/{id}/seasons", list(id = player_id))
}

tennis_players_statistics <- function(player_id, season = NULL, surface = NULL, from = NULL, to = NULL, tier = NULL,
                                      round = NULL, opponent = NULL, opponent_rank_max = NULL, result = NULL, status =
                                      NULL, before_match = NULL, last_n = NULL) {
  tennis_get("/v1/players/{id}/statistics", list(id = player_id, season = season, surface = surface, from = from, to
    = to, tier = tier, round = round, opponent = opponent, opponent_rank_max = opponent_rank_max, result = result,
    status = status, before_match = before_match, last_n = last_n))
}

tennis_players_season_statistics <- function(player_id, from_season = NULL, to_season = NULL, surface = NULL) {
  tennis_get("/v1/players/{id}/statistics/seasons", list(id = player_id, from_season = from_season, to_season =
    to_season, surface = surface))
}

tennis_players_titles <- function(player_id, tier = NULL) {
  tennis_get("/v1/players/{id}/titles", list(id = player_id, tier = tier))
}

tennis_players_rankings <- function(player_id, from = NULL, to = NULL, limit = NULL, page = NULL, cursor = NULL, max =
                                    NULL) {
  tennis_get("/v1/players/{id}/rankings", list(id = player_id, from = from, to = to, limit = limit, page = page,
    cursor = cursor), max = max)
}

tennis_players_elo <- function(player_id, limit = NULL, page = NULL, cursor = NULL, max = NULL) {
  tennis_get("/v1/players/{id}/elo", list(id = player_id, limit = limit, page = page, cursor = cursor), max = max)
}

tennis_players_head_to_head <- function(player_id, opponent_id, limit = NULL, page = NULL, cursor = NULL, max = NULL)
                                        {
  tennis_get("/v1/h2h/{a}/{b}", list(a = player_id, b = opponent_id, limit = limit, page = page, cursor = cursor),
    max = max)
}

tennis_players_head_to_head_statistics <- function(player_id, opponent_id, surface = NULL, season = NULL, tier = NULL)
                                                   {
  tennis_get("/v1/h2h/{a}/{b}/statistics", list(a = player_id, b = opponent_id, surface = surface, season = season,
    tier = tier))
}

# Rankings: The ranking lists, now and on any date, and Elo.

tennis_rankings_current <- function(tour = NULL, limit = NULL, page = NULL, cursor = NULL, max = NULL) {
  tennis_get("/v1/rankings", list(tour = tour, limit = limit, page = page, cursor = cursor), max = max)
}

tennis_rankings_on_date <- function(date, tour = NULL, list = NULL, limit = NULL, page = NULL, cursor = NULL, max =
                                    NULL) {
  tennis_get("/v1/rankings/{date}", list(date = date, tour = tour, list = list, limit = limit, page = page, cursor =
    cursor), max = max)
}

tennis_rankings_elo <- function(tour = NULL, surface = NULL, limit = NULL, page = NULL, cursor = NULL, max = NULL) {
  tennis_get("/v1/elo", list(tour = tour, surface = surface, limit = limit, page = page, cursor = cursor), max =
    max)
}

# Tournaments: Tournaments, their seasons, draws and champions, and the week's calendar.

tennis_tournaments_search <- function(search = NULL, tour = NULL, tier = NULL, limit = NULL, page = NULL, cursor =
                                      NULL, max = NULL) {
  tennis_get("/v1/tournaments", list(search = search, tour = tour, tier = tier, limit = limit, page = page, cursor =
    cursor), max = max)
}

tennis_tournaments_get <- function(tournament_id) {
  tennis_get("/v1/tournaments/{id}", list(id = tournament_id))
}

tennis_tournaments_champions <- function(tournament_id) {
  tennis_get("/v1/tournaments/{id}/champions", list(id = tournament_id))
}

tennis_tournaments_season <- function(tournament_id, season, has_points = NULL, has_statistics = NULL, limit = NULL,
                                      page = NULL, cursor = NULL, max = NULL) {
  tennis_get("/v1/tournaments/{id}/{season}", list(id = tournament_id, season = season, has_points = has_points,
    has_statistics = has_statistics, limit = limit, page = page, cursor = cursor), max = max)
}

tennis_tournaments_draw <- function(tournament_id, season) {
  tennis_get("/v1/tournaments/{id}/{season}/draw", list(id = tournament_id, season = season))
}

tennis_tournaments_calendar <- function(date = NULL, tour = NULL, tier = NULL, season = NULL, from = NULL, to = NULL,
                                        surface = NULL, limit = NULL, page = NULL, cursor = NULL, max = NULL) {
  tennis_get("/v1/calendar", list(date = date, tour = tour, tier = tier, season = season, from = from, to = to,
    surface = surface, limit = limit, page = page, cursor = cursor), max = max)
}

# Doubles: Doubles matches and pairs.

tennis_doubles_on_day <- function(date = NULL, tour = NULL, tier = NULL, limit = NULL, page = NULL, cursor = NULL, max
                                  = NULL) {
  tennis_get("/v1/doubles", list(date = date, tour = tour, tier = tier, limit = limit, page = page, cursor =
    cursor), max = max)
}

tennis_doubles_statistics <- function(match_id) {
  tennis_get("/v1/doubles/matches/{id}/statistics", list(id = match_id))
}

tennis_doubles_points <- function(match_id) {
  tennis_get("/v1/doubles/matches/{id}/points", list(id = match_id))
}

tennis_doubles_pair <- function(pair_id, limit = NULL, page = NULL, cursor = NULL, max = NULL) {
  tennis_get("/v1/doubles/pairs/{id}", list(id = pair_id, limit = limit, page = page, cursor = cursor), max = max)
}

# Markets: What closing prices have said about results, counted over the whole archive.

tennis_markets_accuracy <- function() {
  tennis_get("/v1/markets/accuracy")
}

tennis_markets_upsets <- function() {
  tennis_get("/v1/markets/upsets")
}

tennis_markets_margins <- function() {
  tennis_get("/v1/markets/margins")
}

# Records: Who has won most.

tennis_records_all_time <- function(tour = NULL) {
  tennis_get("/v1/records", list(tour = tour))
}

tennis_records_season <- function(season, tour = NULL) {
  tennis_get("/v1/records/{season}", list(season = season, tour = tour))
}

# Database: What is held, how current it is, and one search over it all.

tennis_database_search <- function(q) {
  tennis_get("/v1/search", list(q = q))
}

tennis_database_coverage <- function(season = NULL, tour = NULL, tier = NULL) {
  tennis_get("/v1/meta/coverage", list(season = season, tour = tour, tier = tier))
}

tennis_database_freshness <- function() {
  tennis_get("/v1/freshness")
}

tennis_database_changes <- function(since = NULL, dataset = NULL, tour = NULL, per_page = NULL, cursor = NULL, max =
                                    NULL) {
  tennis_get("/v1/changes", list(since = since, dataset = dataset, tour = tour, per_page = per_page, cursor =
    cursor), max = max)
}

# Account: Your key.

tennis_account_usage <- function() {
  tennis_get("/v1/usage")
}
