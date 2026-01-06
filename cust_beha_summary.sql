-- View: Customer Summary
-- Purpose: Reusable customer segmentation and purchase summary

CREATE OR REPLACE VIEW customer_summary_view AS
SELECT
    customer_id,
    COUNT(item_purchased) AS total_orders,
    SUM(purchase_amount) AS total_spent,
    MAX(purchase_frequency_days) AS purchase_timing_days,
    CASE
        WHEN COUNT(item_purchased) = 1 THEN 'New'
        WHEN COUNT(item_purchased) BETWEEN 2 AND 10 THEN 'Returning'
        ELSE 'Loyal'
    END AS customer_segment
FROM customer_data
GROUP BY customer_id;
