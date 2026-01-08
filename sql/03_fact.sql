DROP TABLE IF EXISTS fact_daily_product;

CREATE TABLE fact_daily_product AS
SELECT
  event_date,
  product_id,
  count(DISTINCT(user_id)) FILTER(WHERE event_type='view') AS viewers,
  count(DISTINCT(user_id)) FILTER(WHERE event_type='cart') AS cart_users,
  count(DISTINCT(user_id)) FILTER(WHERE event_type='remove_from_cart') AS cart_removers,
  count(DISTINCT(user_id)) FILTER(WHERE event_type='purchase' AND price > 0) AS purchasers,
  COALESCE(SUM(price) FILTER(WHERE event_type='purchase' AND price > 0), 0) AS gross_revenue,
  COALESCE(SUM(price) FILTER(WHERE event_type='purchase' AND price < 0), 0) AS return_amount,
  COALESCE(SUM(price) FILTER(WHERE event_type='putchase'), 0) AS net_revenue
FROM stg_events
GROUP BY event_date, product_id;
