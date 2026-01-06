-- Q4. compare the average purchase amounts  between standard and express shipping ?

SELECT shipping_type,
AVG(purchase_amount)
FROM customer_data
WHERE shipping_type IN ('standard','express')
GROUP BY shipping_type;