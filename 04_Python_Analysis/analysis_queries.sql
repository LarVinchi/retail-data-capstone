/*
===============================================================================
CAPSTONE PROJECT: RETAIL DATA ANALYSIS
SQL Analysis Script (Day 3-5)
Author: [Your Name]
Database: retail_capstone.db
===============================================================================
*/

-- ============================================================================
-- QUESTION 1: EXECUTIVE OVERVIEW
-- Objective: Which region is generating the highest profit?
-- Skills: JOIN, GROUP BY, ORDER BY
-- ============================================================================

SELECT 
    r.region,
    COUNT(s.transaction_id) AS total_transactions,
    ROUND(SUM(s.net_revenue), 2) AS total_revenue,
    ROUND(SUM(s.profit), 2) AS total_profit,
    ROUND((SUM(s.profit) / SUM(s.net_revenue)) * 100, 2) AS profit_margin_pct
FROM sales_transactions s
JOIN sales_reps r ON s.sales_rep_id = r.sales_rep_id
GROUP BY r.region
ORDER BY total_profit DESC;


-- ============================================================================
-- QUESTION 2: CUSTOMER LEADERBOARD (Window Functions)
-- Objective: Who are our top 10 most valuable customers?
-- Skills: JOIN, GROUP BY, WINDOW FUNCTION (RANK)
-- ============================================================================

SELECT 
    RANK() OVER (ORDER BY SUM(s.net_revenue) DESC) AS rank,
    c.customer_name,
    c.country,
    c.customer_type,
    ROUND(SUM(s.net_revenue), 2) AS total_spent
FROM sales_transactions s
JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.customer_id
LIMIT 10;


-- ============================================================================
-- QUESTION 3: CHURN RISK ANALYSIS
-- Objective: How much revenue have we lost from churned customers?
-- Skills: WHERE Clause, Aggregation
-- ============================================================================

SELECT 
    c.customer_type,
    COUNT(DISTINCT c.customer_id) AS churned_customer_count,
    ROUND(SUM(s.net_revenue), 2) AS lost_revenue
FROM sales_transactions s
JOIN customers c ON s.customer_id = c.customer_id
WHERE c.churn_flag = 1
GROUP BY c.customer_type;


-- ============================================================================
-- QUESTION 4: PRODUCT PERFORMANCE (Filtering)
-- Objective: Which products have high revenue (> $50,000) but low profit margins (< 20%)?
-- Skills: HAVING Clause
-- ============================================================================

SELECT 
    p.product_name,
    p.category,
    ROUND(SUM(s.net_revenue), 2) AS revenue,
    ROUND(SUM(s.profit), 2) AS profit,
    ROUND((SUM(s.profit) / SUM(s.net_revenue)) * 100, 2) AS margin_pct
FROM sales_transactions s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_id
HAVING revenue > 50000 AND margin_pct < 20
ORDER BY margin_pct ASC;


-- ============================================================================
-- QUESTION 5: SALES REP COMMISSION CHECK
-- Objective: Calculate total sales for each rep to determine bonuses.
-- Skills: JOIN, Aggregation
-- ============================================================================

SELECT 
    sr.rep_name,
    sr.region,
    ROUND(SUM(s.net_revenue), 2) AS total_sales,
    CASE 
        WHEN SUM(s.net_revenue) > 200000 THEN 'Gold Bonus'
        WHEN SUM(s.net_revenue) > 150000 THEN 'Silver Bonus'
        ELSE 'Standard'
    END AS bonus_tier
FROM sales_transactions s
JOIN sales_reps sr ON s.sales_rep_id = sr.sales_rep_id
GROUP BY sr.sales_rep_id
ORDER BY total_sales DESC;