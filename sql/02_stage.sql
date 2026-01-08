DROP TABLE IF EXISTS stg_events;

CREATE TABLE stg_events AS
SELECT
  user_id,
  product_id,
  date(event_time) AS event_date,
  LOWER(event_type) AS event_type,
  COALESCE(price,0) AS price
FROM raw_events
WHERE user_id IS NOT NULL
  AND product_id IS NOT NULL
  AND event_time IS NOT NULL
  AND event_type IS NOT NULL;
