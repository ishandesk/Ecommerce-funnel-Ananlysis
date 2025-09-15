-- Key Funnel Metrics per overall and by month/source/device/category

-- 1) Overall funnel counts by unique sessions
WITH base AS (
  SELECT session_id,
         MAX(CASE WHEN event_type = 'view' THEN 1 ELSE 0 END) AS viewed,
         MAX(CASE WHEN event_type = 'add_to_cart' THEN 1 ELSE 0 END) AS added,
         MAX(CASE WHEN event_type = 'checkout' THEN 1 ELSE 0 END) AS checkout,
         MAX(CASE WHEN event_type = 'purchase' THEN 1 ELSE 0 END) AS purchased
  FROM events
  GROUP BY session_id
)
SELECT
  SUM(viewed)    AS sessions_with_view,
  SUM(added)     AS sessions_with_add_to_cart,
  SUM(checkout)  AS sessions_with_checkout,
  SUM(purchased) AS sessions_with_purchase,
  ROUND(100.0 * SUM(added)::numeric / NULLIF(SUM(viewed),0), 2)     AS pct_view_to_atc,
  ROUND(100.0 * SUM(checkout)::numeric / NULLIF(SUM(added),0), 2)   AS pct_atc_to_checkout,
  ROUND(100.0 * SUM(purchased)::numeric / NULLIF(SUM(checkout),0),2)AS pct_checkout_to_purchase,
  ROUND(100.0 * SUM(purchased)::numeric / NULLIF(SUM(viewed),0), 2) AS pct_view_to_purchase
FROM base;

-- 2) Monthly funnel by session start month (using first event_time in a session)
WITH session_first AS (
  SELECT session_id, MIN(event_time) AS first_time
  FROM events
  GROUP BY session_id
),
labeled AS (
  SELECT e.session_id, DATE_TRUNC('month', sf.first_time) AS month,
         MAX(CASE WHEN e.event_type = 'view' THEN 1 ELSE 0 END) AS viewed,
         MAX(CASE WHEN e.event_type = 'add_to_cart' THEN 1 ELSE 0 END) AS added,
         MAX(CASE WHEN e.event_type = 'checkout' THEN 1 ELSE 0 END) AS checkout,
         MAX(CASE WHEN e.event_type = 'purchase' THEN 1 ELSE 0 END) AS purchased
  FROM events e
  JOIN session_first sf USING (session_id)
  GROUP BY e.session_id, month
)
SELECT month::date,
       SUM(viewed)    AS sessions_with_view,
       SUM(added)     AS sessions_with_add_to_cart,
       SUM(checkout)  AS sessions_with_checkout,
       SUM(purchased) AS sessions_with_purchase,
       ROUND(100.0 * SUM(added)::numeric / NULLIF(SUM(viewed),0), 2)     AS pct_view_to_atc,
       ROUND(100.0 * SUM(checkout)::numeric / NULLIF(SUM(added),0), 2)   AS pct_atc_to_checkout,
       ROUND(100.0 * SUM(purchased)::numeric / NULLIF(SUM(checkout),0),2)AS pct_checkout_to_purchase,
       ROUND(100.0 * SUM(purchased)::numeric / NULLIF(SUM(viewed),0), 2) AS pct_view_to_purchase
FROM labeled
GROUP BY month
ORDER BY month;

-- 3) Category-wise sales trend (monthly revenue)
SELECT DATE_TRUNC('month', o.order_time)::date AS month,
       p.category,
       SUM(p.price) AS revenue_approx -- approximating order lines by purchase events * price
FROM events e
JOIN products p ON e.product_id = p.product_id
JOIN orders o ON e.session_id = o.session_id AND e.event_type = 'purchase'
GROUP BY 1, 2
ORDER BY 1, 2;

-- 4) Conversion by acquisition source
WITH base AS (
  SELECT session_id, source,
         MAX(CASE WHEN event_type = 'view' THEN 1 ELSE 0 END) AS viewed,
         MAX(CASE WHEN event_type = 'add_to_cart' THEN 1 ELSE 0 END) AS added,
         MAX(CASE WHEN event_type = 'checkout' THEN 1 ELSE 0 END) AS checkout,
         MAX(CASE WHEN event_type = 'purchase' THEN 1 ELSE 0 END) AS purchased
  FROM events
  GROUP BY session_id, source
)
SELECT source,
       SUM(viewed) AS sessions_with_view,
       SUM(purchased) AS sessions_with_purchase,
       ROUND(100.0 * SUM(purchased)::numeric / NULLIF(SUM(viewed),0), 2) AS view_to_purchase_rate
FROM base
GROUP BY source
ORDER BY view_to_purchase_rate DESC;

-- 5) First-time vs Repeat buyers (SQL only approach)
WITH first_purchase AS (
  SELECT user_id, MIN(order_time) AS first_time
  FROM orders
  GROUP BY user_id
),
user_orders AS (
  SELECT o.user_id,
         DATE_TRUNC('month', o.order_time)::date AS month,
         CASE WHEN o.order_time = (SELECT MIN(o2.order_time) FROM orders o2 WHERE o2.user_id = o.user_id)
              THEN 'First-Time' ELSE 'Repeat' END AS order_type,
         o.order_amount
  FROM orders o
)
SELECT month, order_type,
       COUNT(*) AS num_orders,
       ROUND(AVG(order_amount)::numeric,2) AS avg_order_value
FROM user_orders
GROUP BY month, order_type
ORDER BY month, order_type;