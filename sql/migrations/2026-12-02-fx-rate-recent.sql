-- Today's FX rates and failed lookups, shared between requests for a short time
-- (docs/api/currencies.md). Past-day rates stay in trip_fx_rate_cache. rate is NULL when
-- the provider gave no rate. Rows older than two days are removed by the API.

CREATE TABLE IF NOT EXISTS trip_fx_rate_recent (
  rate_date DATE NOT NULL,
  from_currency CHAR(3) NOT NULL,
  to_currency CHAR(3) NOT NULL,
  rate DECIMAL(24,10) NULL,
  fetched_at DATETIME NOT NULL,
  PRIMARY KEY (rate_date, from_currency, to_currency),
  KEY idx_trip_fx_rate_recent_fetched (fetched_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
