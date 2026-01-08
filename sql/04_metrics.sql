DROP TABLE IF EXISTS metrics_daily_product;

CREATE TABLE metrics_daily_product AS
SELECT
  event_date,
  product_id,
  viewers,
  purchasers,
  gross_revenue,
  CASE WHEN viewers > 0 THEN  purchasers::FLOAT / viewers END AS conversion_rate,
  CASE WHEN purchasers > 0 THEN gross_revenue::FLOAT / purchasers END AS aov
FROM fact_daily_product;


  -- 전환율 범위
SELECT *
FROM metrics_daily_product
WHERE aov < 0;
