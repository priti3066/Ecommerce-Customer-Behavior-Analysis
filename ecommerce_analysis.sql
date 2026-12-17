/*
Project: E-commerce Customer Behaviour & Purchase Analysis
Database: ecommerce_analysis
Schema: ecommerce
Tools: PostgreSQL + Power BI

This script uses the nine analysis tables already created in the
ecommerce schema. It is designed for portfolio review and reproducibility.

Important:
- Revenue in monthly_sales is the project's total sales measure.
- In regional_analysis, total_revenue is product revenue and total_freight
  is freight. The combined amount is calculated below.
- cohort_retention.month_1 is stored in percentage points in the source
  table. For example, 0.7163 means 0.7163%, not 71.63%.
*/

-- =========================================================
-- 1. List the analysis tables in the project schema
-- =========================================================
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'ecommerce'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;


-- =========================================================
-- 2. Monthly sales and order trend
-- =========================================================
SELECT
    order_month,
    year,
    total_orders,
    total_sales,
    average_order_value
FROM ecommerce.monthly_sales
ORDER BY order_month;


-- =========================================================
-- 3. Annual sales performance
-- Recalculates annual AOV from total sales / total orders
-- =========================================================
SELECT
    year,
    SUM(total_orders) AS total_orders,
    ROUND(SUM(total_sales)::numeric, 2) AS total_sales,
    ROUND(
        SUM(total_sales)::numeric / NULLIF(SUM(total_orders), 0),
        2
    ) AS average_order_value
FROM ecommerce.monthly_sales
GROUP BY year
ORDER BY year;


-- =========================================================
-- 4. Top 10 product categories by product revenue
-- =========================================================
SELECT
    category_display,
    total_orders,
    total_items,
    ROUND(total_revenue::numeric, 2) AS product_revenue,
    ROUND(total_freight::numeric, 2) AS freight,
    ROUND(average_product_price::numeric, 2) AS average_product_price,
    revenue_percentage,
    ROUND(revenue_per_order::numeric, 2) AS revenue_per_order
FROM ecommerce.category_analysis
ORDER BY total_revenue DESC
LIMIT 10;


-- =========================================================
-- 5. Revenue performance by state
-- total_revenue + total_freight = revenue including freight
-- =========================================================
SELECT
    customer_state,
    total_orders,
    total_items,
    ROUND(total_revenue::numeric, 2) AS product_revenue,
    ROUND(total_freight::numeric, 2) AS freight,
    ROUND((total_revenue + total_freight)::numeric, 2)
        AS revenue_including_freight,
    ROUND(
        (total_revenue + total_freight)::numeric
        / NULLIF(total_orders, 0),
        2
    ) AS average_order_value_including_freight
FROM ecommerce.regional_analysis
ORDER BY revenue_including_freight DESC;


-- =========================================================
-- 6. Overall customer purchasing behaviour
-- =========================================================
SELECT
    customer_type,
    COUNT(*) AS customer_count,
    ROUND(SUM(total_spent)::numeric, 2) AS total_customer_revenue,
    ROUND(AVG(total_spent)::numeric, 2) AS average_spending_per_customer
FROM ecommerce.customer_revenue
GROUP BY customer_type
ORDER BY total_customer_revenue DESC;


-- =========================================================
-- 7. Repeat customer metrics
-- =========================================================
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (
        WHERE customer_type = 'Repeat Customer'
    ) AS repeat_customers,
    COUNT(*) FILTER (
        WHERE customer_type = 'One-time Customer'
    ) AS one_time_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE customer_type = 'Repeat Customer'
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS repeat_customer_rate_percentage
FROM ecommerce.customer_revenue;


-- =========================================================
-- 8. RFM customer segment analysis
-- =========================================================
SELECT
    customer_segment,
    COUNT(*) AS customers,
    ROUND(AVG(recency_days)::numeric, 2) AS average_recency_days,
    ROUND(AVG(frequency)::numeric, 2) AS average_purchase_frequency,
    ROUND(AVG(monetary)::numeric, 2) AS average_monetary_value,
    ROUND(SUM(monetary)::numeric, 2) AS segment_revenue
FROM ecommerce.customer_rfm
GROUP BY customer_segment
ORDER BY customers DESC;


-- =========================================================
-- 9. Cohort retention: Month 1
-- Keep month_1 in its original percentage-point scale.
-- =========================================================
SELECT
    cohort_month,
    month_1
FROM ecommerce.cohort_retention
ORDER BY cohort_month;


-- =========================================================
-- 10. Inspect payment-method analysis
-- The exact field names are shown by SELECT * so this query
-- remains compatible with the imported summary table.
-- =========================================================
SELECT *
FROM ecommerce.payment_method_analysis;


-- =========================================================
-- 11. Inspect delivery-delay and satisfaction analysis
-- =========================================================
SELECT *
FROM ecommerce.delay_satisfaction_analysis;


-- =========================================================
-- 12. Inspect customer complaint analysis
-- =========================================================
SELECT *
FROM ecommerce.complaint_analysis;


-- =========================================================
-- 13. Basic NULL checks on key fields used in the dashboards
-- =========================================================
SELECT
    'monthly_sales' AS table_name,
    COUNT(*) FILTER (WHERE order_month IS NULL) AS null_key_rows,
    COUNT(*) FILTER (WHERE total_sales IS NULL) AS null_value_rows
FROM ecommerce.monthly_sales

UNION ALL

SELECT
    'category_analysis',
    COUNT(*) FILTER (WHERE category_display IS NULL),
    COUNT(*) FILTER (WHERE total_revenue IS NULL)
FROM ecommerce.category_analysis

UNION ALL

SELECT
    'regional_analysis',
    COUNT(*) FILTER (WHERE customer_state IS NULL),
    COUNT(*) FILTER (WHERE total_revenue IS NULL)
FROM ecommerce.regional_analysis

UNION ALL

SELECT
    'customer_revenue',
    COUNT(*) FILTER (WHERE customer_type IS NULL),
    COUNT(*) FILTER (WHERE total_spent IS NULL)
FROM ecommerce.customer_revenue

UNION ALL

SELECT
    'customer_rfm',
    COUNT(*) FILTER (WHERE customer_segment IS NULL),
    COUNT(*) FILTER (WHERE monetary IS NULL)
FROM ecommerce.customer_rfm;
