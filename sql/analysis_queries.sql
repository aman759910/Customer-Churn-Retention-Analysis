-- Project 2: Customer Churn & Retention Analysis (fictional subscription business "StreamNest")
-- Tables: customers(customer_id, signup_date, plan, contract_type, city, age_group, payment_method,
--         monthly_charge, tenure_months, churned, churn_date, churn_reason)
--         tickets(ticket_id, customer_id, ticket_date, category, status)

-- Q0. Data quality checks (all should return 0)
SELECT 'duplicate customer ids' AS check_name, COUNT(*)-COUNT(DISTINCT customer_id) AS issues FROM customers
UNION ALL SELECT 'orphan tickets', COUNT(*) FROM tickets WHERE customer_id NOT IN (SELECT customer_id FROM customers)
UNION ALL SELECT 'churned without date', COUNT(*) FROM customers WHERE churned='Yes' AND churn_date=''
UNION ALL SELECT 'retained with churn reason', COUNT(*) FROM customers WHERE churned='No' AND churn_reason<>''
UNION ALL SELECT 'zero or negative tenure', COUNT(*) FROM customers WHERE tenure_months<=0;

-- Q1. Headline KPIs
SELECT COUNT(*) AS total_customers,
       SUM(churned='Yes') AS churned_customers,
       ROUND(100.0*SUM(churned='Yes')/COUNT(*),2) AS churn_rate_pct,  -- 29.65 exactly; Power BI shows 29.7%
       SUM(CASE WHEN churned='Yes' THEN monthly_charge END) AS monthly_revenue_lost,
       SUM(monthly_charge) AS total_monthly_revenue_base,
       ROUND(AVG(monthly_charge),0) AS avg_monthly_charge
FROM customers;

-- Q2. Churn by contract type
SELECT contract_type, COUNT(*) AS customers, SUM(churned='Yes') AS churned,
       ROUND(100.0*SUM(churned='Yes')/COUNT(*),1) AS churn_rate_pct
FROM customers GROUP BY contract_type ORDER BY churn_rate_pct DESC;

-- Q3. Churn by plan
SELECT plan, COUNT(*) AS customers, SUM(churned='Yes') AS churned,
       ROUND(100.0*SUM(churned='Yes')/COUNT(*),1) AS churn_rate_pct
FROM customers GROUP BY plan ORDER BY churn_rate_pct DESC;

-- Q4. Churn by number of support tickets (CTE + LEFT JOIN so customers with 0 tickets are kept)
WITH t AS (SELECT customer_id, COUNT(*) AS n FROM tickets GROUP BY customer_id)
SELECT CASE WHEN COALESCE(t.n,0)=0 THEN '0 tickets'
            WHEN t.n<=2 THEN '1-2 tickets'
            WHEN t.n<=4 THEN '3-4 tickets'
            ELSE '5+ tickets' END AS ticket_band,
       COUNT(*) AS customers, SUM(c.churned='Yes') AS churned,
       ROUND(100.0*SUM(c.churned='Yes')/COUNT(*),1) AS churn_rate_pct
FROM customers c LEFT JOIN t ON t.customer_id=c.customer_id
GROUP BY ticket_band ORDER BY MIN(COALESCE(t.n,0));

-- Q5. Churn by tenure band
SELECT CASE WHEN tenure_months<=6 THEN '0-6 months'
            WHEN tenure_months<=12 THEN '7-12 months'
            WHEN tenure_months<=24 THEN '13-24 months'
            ELSE '25+ months' END AS tenure_band,
       COUNT(*) AS customers, SUM(churned='Yes') AS churned,
       ROUND(100.0*SUM(churned='Yes')/COUNT(*),1) AS churn_rate_pct
FROM customers GROUP BY tenure_band ORDER BY MIN(tenure_months);

-- Q6. Churn by age group, city, payment method
SELECT 'age_group' AS dimension, age_group AS value, COUNT(*) AS customers,
       ROUND(100.0*SUM(churned='Yes')/COUNT(*),1) AS churn_rate_pct FROM customers GROUP BY age_group
UNION ALL
SELECT 'city', city, COUNT(*), ROUND(100.0*SUM(churned='Yes')/COUNT(*),1) FROM customers GROUP BY city
UNION ALL
SELECT 'payment_method', payment_method, COUNT(*), ROUND(100.0*SUM(churned='Yes')/COUNT(*),1) FROM customers GROUP BY payment_method;

-- Q7. Churn reasons and the revenue each one cost
SELECT churn_reason, COUNT(*) AS customers, SUM(monthly_charge) AS monthly_revenue_lost,
       ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM customers WHERE churned='Yes'),1) AS pct_of_churn
FROM customers WHERE churned='Yes' GROUP BY churn_reason ORDER BY customers DESC;

-- Q8. Combined risk segment: contract x ticket volume
WITH t AS (SELECT customer_id, COUNT(*) AS n FROM tickets GROUP BY customer_id)
SELECT c.contract_type, CASE WHEN COALESCE(t.n,0)>=3 THEN '3+ tickets' ELSE '0-2 tickets' END AS tickets,
       COUNT(*) AS customers, ROUND(100.0*SUM(c.churned='Yes')/COUNT(*),1) AS churn_rate_pct
FROM customers c LEFT JOIN t ON t.customer_id=c.customer_id
GROUP BY c.contract_type, tickets ORDER BY churn_rate_pct DESC;

-- Q9. Churn by signup-year cohort
SELECT SUBSTR(signup_date,1,4) AS signup_year, COUNT(*) AS customers,
       ROUND(100.0*SUM(churned='Yes')/COUNT(*),1) AS churn_rate_pct
FROM customers GROUP BY signup_year ORDER BY signup_year;

-- Q10. Churned customers per month (trend)
SELECT SUBSTR(churn_date,1,7) AS churn_month, COUNT(*) AS churned_customers
FROM customers WHERE churned='Yes' GROUP BY churn_month ORDER BY churn_month;

-- Q11. Ticket category mix: churned vs retained customers
SELECT tk.category, c.churned, COUNT(*) AS tickets
FROM tickets tk JOIN customers c ON c.customer_id=tk.customer_id
GROUP BY tk.category, c.churned ORDER BY tk.category, c.churned;

-- Q12. Highest-risk active customers for the retention team (rule-based, transparent)
WITH t AS (SELECT customer_id, COUNT(*) AS n FROM tickets GROUP BY customer_id)
SELECT c.customer_id, c.plan, c.contract_type, c.tenure_months, COALESCE(t.n,0) AS tickets,
       (c.contract_type='Monthly')*2 + (COALESCE(t.n,0)>=3)*2 + (c.tenure_months<=6)*1 AS risk_score
FROM customers c LEFT JOIN t ON t.customer_id=c.customer_id
WHERE c.churned='No' ORDER BY risk_score DESC, tickets DESC LIMIT 10;
