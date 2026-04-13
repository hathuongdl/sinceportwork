---
title: "Monthly Revenue & Cohort Report"
description: "SQL pipeline that calculates MoM revenue growth, cohort retention, and per-channel performance for the monthly executive report."
date: 2024-10-01
dialect: PostgreSQL
github_url: "https://github.com/yourusername/sql-scripts/blob/main/monthly_revenue.sql"
tags: [SQL, PostgreSQL, Revenue, Cohort]
---

## Purpose

This script powers the monthly revenue dashboard delivered to the executive team every first Monday.
It runs against the data warehouse and produces three output tables consumed by Tableau.

## Revenue by Month & Channel

```sql
WITH monthly_revenue AS (
  SELECT
    DATE_TRUNC('month', order_date)  AS month,
    acquisition_channel,
    COUNT(DISTINCT customer_id)      AS unique_customers,
    COUNT(order_id)                  AS total_orders,
    SUM(revenue)                     AS gross_revenue,
    SUM(revenue) / COUNT(order_id)   AS avg_order_value
  FROM orders
  WHERE order_date >= CURRENT_DATE - INTERVAL '13 months'
    AND status != 'cancelled'
  GROUP BY 1, 2
),
growth AS (
  SELECT
    *,
    LAG(gross_revenue) OVER (
      PARTITION BY acquisition_channel ORDER BY month
    ) AS prev_month_revenue,
    ROUND(
      (gross_revenue - LAG(gross_revenue) OVER (
        PARTITION BY acquisition_channel ORDER BY month
      )) * 100.0 /
      NULLIF(LAG(gross_revenue) OVER (
        PARTITION BY acquisition_channel ORDER BY month
      ), 0), 2
    ) AS mom_growth_pct
  FROM monthly_revenue
)
SELECT * FROM growth
ORDER BY month DESC, gross_revenue DESC;
```

## Cohort Retention Matrix

```sql
WITH cohort_base AS (
  SELECT
    customer_id,
    DATE_TRUNC('month', MIN(order_date)) AS cohort_month
  FROM orders
  GROUP BY customer_id
),
activity AS (
  SELECT
    o.customer_id,
    c.cohort_month,
    DATE_TRUNC('month', o.order_date) AS order_month,
    EXTRACT(MONTH FROM AGE(
      DATE_TRUNC('month', o.order_date), c.cohort_month
    )) AS period_number
  FROM orders o
  JOIN cohort_base c USING (customer_id)
)
SELECT
  cohort_month,
  period_number,
  COUNT(DISTINCT customer_id) AS retained_customers
FROM activity
GROUP BY 1, 2
ORDER BY 1, 2;
```

## Notes

- Cancelled orders are excluded via `status != 'cancelled'`.
- MoM growth uses `NULLIF` to prevent division-by-zero on new channels.
- Cohort period 0 = acquisition month; period 1 = first month post-acquisition.
