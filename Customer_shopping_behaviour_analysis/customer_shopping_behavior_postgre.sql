--1
SELECT gender, sum(purchase_amount) AS revenue
FROM customer
GROUP BY gender

--2

SELECT customer_id,purchase_amount
FROM customer
WHERE discount_applied='Yes' and purchase_amount >= (SELECT AVG(purchase_amount) FROM customer)

--3

SELECT item_purchased, ROUND(AVG(review_rating),2) as average_review
FROM customer
GROUP BY item_purchased
order by AVG(review_rating)  desc
limit 5

--4

SELECT shipping_type, ROUND(AVG(purchase_amount::numeric),2) as average_spend
FROM customer
WHERE shipping_type in ('Standard','Express')
GROUP BY shipping_type
ORDER BY AVG(purchase_amount) DESC

--5

SELECT subscription_status , 
ROUND(AVG(purchase_amount),2) AS avg_revenue,
ROUND(SUM(purchase_amount),2) AS total_revenue,
COUNT(customer_id) as Total_number
FROM customer
GROUP BY subscription_status

