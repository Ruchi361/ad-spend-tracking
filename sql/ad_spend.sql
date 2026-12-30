-- ROAS = ad sales / ad spend

-- name: channel_summary
SELECT
    channel,
    SUM(spend) AS spend,
    SUM(ad_sales) AS ad_sales,
    ROUND(SUM(ad_sales) / SUM(spend), 2) AS roas,
    ROUND(SUM(spend) / SUM(clicks), 1) AS cost_per_click
FROM ad_spend
GROUP BY channel
ORDER BY spend DESC;

-- name: product_roas
SELECT
    product,
    SUM(spend) AS spend,
    ROUND(SUM(ad_sales) / SUM(spend), 2) AS roas,
    ROUND(100.0 * SUM(spend) / SUM(SUM(spend)) OVER (), 1) AS spend_share
FROM ad_spend
GROUP BY product
ORDER BY roas;

-- name: spend_jumps
-- Compare each day with the average of the 7 days before it.
-- A single previous day is too noisy, a small dip makes the next normal day look like a jump.
WITH d AS (
    SELECT
        *,
        AVG(spend) OVER w AS avg_7d,
        SUM(ad_sales) OVER w / SUM(spend) OVER w AS roas_7d,
        COUNT(*) OVER w AS days_before
    FROM ad_spend
    WINDOW w AS (PARTITION BY channel, product ORDER BY date ROWS BETWEEN 7 PRECEDING AND 1 PRECEDING)
)
SELECT
    date, channel, product, spend,
    ROUND(avg_7d) AS avg_7d,
    ROUND(100 * (spend / avg_7d - 1)) AS jump_pct,
    ROUND(ad_sales / spend, 2) AS roas,
    ROUND(roas_7d, 2) AS roas_7d
FROM d
WHERE days_before = 7
  AND spend > 1.3 * avg_7d
ORDER BY date, jump_pct DESC;

-- name: spend_without_stock
SELECT
    channel, product,
    MIN(date) AS from_date,
    MAX(date) AS to_date,
    COUNT(*) AS days,
    SUM(spend) AS spend
FROM ad_spend
WHERE in_stock = 0
GROUP BY channel, product
ORDER BY spend DESC;
