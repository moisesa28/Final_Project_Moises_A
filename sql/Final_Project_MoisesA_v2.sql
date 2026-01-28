CREATE TABLE strategy_games_kpi (
  "ID" bigint,
  "Name" text,
  "Developer" text,
  "Genres" text,
  "Original Release Date" date,
  "Average User Rating" double precision,
  "User Rating Count" bigint,
  "Price" double precision,
  is_free integer,
  has_iap integer,
  language_count integer,
  ratings_per_month double precision,
  success_index double precision,
  success_tier text
);

-- Row count
SELECT COUNT(*) AS rows_loaded
FROM strategy_games_kpi;

-- Check key nulls
SELECT
  SUM(CASE WHEN "ID" IS NULL THEN 1 ELSE 0 END) AS id_nulls,
  SUM(CASE WHEN "Name" IS NULL OR "Name" = '' THEN 1 ELSE 0 END) AS name_nulls,
  SUM(CASE WHEN success_index IS NULL THEN 1 ELSE 0 END) AS success_index_nulls
FROM strategy_games_kpi;


-- Executive KPI's
CREATE OR REPLACE VIEW exec_kpis AS
SELECT
  COUNT(*) AS total_games,
  ROUND(AVG(success_index)::numeric, 3) AS avg_success_index,
  ROUND(AVG("Average User Rating")::numeric, 2) AS avg_user_rating,
  ROUND(AVG("User Rating Count")::numeric, 0) AS avg_rating_count,
  ROUND(AVG(ratings_per_month)::numeric, 2) AS avg_ratings_per_month,
  ROUND((SUM(is_free)::numeric / COUNT(*)) * 100, 1) AS pct_free,
  ROUND((SUM(has_iap)::numeric / COUNT(*)) * 100, 1) AS pct_with_iap,
  ROUND(AVG(language_count)::numeric, 1) AS avg_languages
FROM strategy_games_kpi;

SELECT * FROM exec_kpis;

-- Success Index range
SELECT
  MIN(success_index) AS min_success,
  MAX(success_index) AS max_success,
  AVG(success_index) AS avg_success
FROM strategy_games_kpi;

-- Performance Summary
CREATE OR REPLACE VIEW performance_summary AS
SELECT
  success_tier,
  COUNT(*) AS games,
  ROUND(AVG(success_index)::numeric, 3) AS avg_success_index,
  ROUND(AVG("User Rating Count")::numeric, 0) AS avg_rating_count,
  ROUND(AVG(ratings_per_month)::numeric, 2) AS avg_velocity,
  ROUND(AVG(language_count)::numeric, 1) AS avg_languages,
  ROUND((SUM(has_iap)::numeric / COUNT(*)) * 100, 1) AS pct_with_iap,
  ROUND((SUM(is_free)::numeric / COUNT(*)) * 100, 1) AS pct_free
FROM strategy_games_kpi
GROUP BY success_tier
ORDER BY avg_success_index DESC;

SELECT * FROM performance_summary;

-- Developer Leaderboard
CREATE OR REPLACE VIEW developer_leaderboard AS
SELECT
  "Developer",
  COUNT(*) AS games_published,
  ROUND(AVG(success_index)::numeric, 3) AS avg_success_index,
  SUM("User Rating Count") AS total_ratings,
  ROUND(AVG("Average User Rating")::numeric, 2) AS avg_rating
FROM strategy_games_kpi
GROUP BY "Developer"
HAVING COUNT(*) >= 5
ORDER BY avg_success_index DESC;

SELECT * FROM developer_leaderboard;

--Genre Performance
CREATE OR REPLACE VIEW genre_summary AS
SELECT
  "Genres",
  COUNT(*) AS games,
  ROUND(AVG(success_index)::numeric, 3) AS avg_success_index,
  SUM("User Rating Count") AS total_ratings,
  ROUND(AVG("Average User Rating")::numeric, 2) AS avg_rating
FROM public.strategy_games_kpi
GROUP BY "Genres"
ORDER BY avg_success_index DESC;

SELECT * FROM genre_summary;

-- “Insight-ready” view for Tableau
CREATE OR REPLACE VIEW games_tableau AS
SELECT
  "ID",
  "Name",
  "Developer",
  "Genres",
  "Original Release Date",
  "Average User Rating",
  "User Rating Count",
  "Price",
  is_free,
  has_iap,
  language_count,
  ratings_per_month,
  success_index,
  success_tier,
  CASE
    WHEN language_count > 10 THEN '10+'
    WHEN language_count > 5 THEN '6–10'
    WHEN language_count > 1 THEN '2–5'
    ELSE '1'
  END AS language_bucket
FROM strategy_games_kpi;

SELECT * FROM games_tableau;


SELECT * FROM strategy_games_kpi;