-- Overall revenue by segment
SELECT CASE WHEN c.is_prime=1 THEN 'Prime' ELSE 'Non-Prime' END AS segment,
       ROUND(SUM(o.total_amount),2) AS revenue
FROM orders o
JOIN customers c ON c.id = o.customer_id
WHERE o.status='completed'
GROUP BY segment
ORDER BY segment;

-- Daily revenue by segment
SELECT DATE(o.order_date) AS d,
       CASE WHEN c.is_prime=1 THEN 'Prime' ELSE 'Non-Prime' END AS segment,
       ROUND(SUM(o.total_amount),2) AS revenue
FROM orders o JOIN customers c ON c.id=o.customer_id
WHERE o.status='completed'
GROUP BY 1,2
ORDER BY 1,2;

-- Monthly revenue pivot
WITH m AS (
  SELECT strftime('%Y-%m-01', o.order_date) AS mth,
         CASE WHEN c.is_prime=1 THEN 'Prime' ELSE 'Non-Prime' END AS segment,
         SUM(o.total_amount) AS revenue
  FROM orders o JOIN customers c ON c.id=o.customer_id
  WHERE o.status='completed'
  GROUP BY 1,2
)
SELECT mth,
       SUM(CASE WHEN segment='Prime' THEN revenue ELSE 0 END)     AS prime_revenue,
       SUM(CASE WHEN segment='Non-Prime' THEN revenue ELSE 0 END) AS nonprime_revenue
FROM m
GROUP BY mth
ORDER BY mth;

-- Prime revenue share by month
WITH m AS (
  SELECT strftime('%Y-%m-01', o.order_date) AS mth,
         CASE WHEN c.is_prime=1 THEN 'Prime' ELSE 'Non-Prime' END AS segment,
         SUM(o.total_amount) AS revenue
  FROM orders o JOIN customers c ON c.id=o.customer_id
  WHERE o.status='completed'
  GROUP BY 1,2
),
t AS (
  SELECT mth, segment, revenue,
         SUM(revenue) OVER (PARTITION BY mth) AS total_rev
  FROM m
)
SELECT mth, segment, ROUND(100.0 * revenue / total_rev, 2) AS pct_share
FROM t
ORDER BY mth, segment;

-- AOV by segment
SELECT CASE WHEN c.is_prime=1 THEN 'Prime' ELSE 'Non-Prime' END AS segment,
       ROUND(AVG(o.total_amount),2) AS aov
FROM orders o JOIN customers c ON c.id=o.customer_id
WHERE o.status='completed'
GROUP BY segment;

-- Orders per customer (distribution)
WITH cust_orders AS (
  SELECT c.id, c.is_prime, COUNT(*) AS n_orders
  FROM customers c
  JOIN orders o ON o.customer_id = c.id AND o.status='completed'
  GROUP BY c.id, c.is_prime
)
SELECT CASE WHEN is_prime=1 THEN 'Prime' ELSE 'Non-Prime' END AS segment,
       SUM(CASE WHEN n_orders=1 THEN 1 ELSE 0 END) AS once,
       SUM(CASE WHEN n_orders BETWEEN 2 AND 3 THEN 1 ELSE 0 END) AS two_to_three,
       SUM(CASE WHEN n_orders>=4 THEN 1 ELSE 0 END) AS four_plus
FROM cust_orders
GROUP BY segment;
