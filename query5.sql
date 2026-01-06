
-- Q5. compare the average spend and total revenue between subscribers and non-subscribers ?

SELECT subscription_status,
COUNT(customer_id) as total_customers,
AVG(purchase_amount) as average_spend,
SUM(purchase_amount) as total_revenue
FROM customer_data
GROUP BY subscription_status
ORDER BY total_revenue,average_spend DESC;