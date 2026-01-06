-- ------------------------------------------------------------------
-- Q2. which customers used discounts and still spend morethan the  average purchase amount ?
-- addional subquestion (avarege purchase_amount)

SELECT AVG(purchase_amount) AS average_purchase_amount
FROM customer_data;
-- -------------------------------------------------------------------------------------
-- ------------------------------------------------------------------------------------
SELECT customer_id, purchase_amount
FROM customer_data
WHERE discount_applied = 'Yes'
  AND purchase_amount >= (
        SELECT AVG(purchase_amount)
        FROM customer_data
    );