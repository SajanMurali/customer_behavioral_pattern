-- Q10. what is the revenue contribution of each age group ?

SELECT age_group,
SUM(purchase_amount) as total_revenue
FROM customer_data
GROUP BY age_group
ORDER BY total_revenue DESC;