-- Q3. which are the top 5 products with the highest average review rating ?

SELECT item_purchased, AVG(review_rating) as "Average_product_rating"
FROM customer_data
GROUP BY item_purchased
ORDER BY AVG(review_rating)
LIMIT 5;
