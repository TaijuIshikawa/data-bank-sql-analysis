--SectionB 
--1.What is the unique count and total amount for each transaction type?
SELECT txn_type,
       COUNT(*) AS total_count,
       SUM(txn_amount) AS total_amount
FROM customer_transactions
GROUP BY txn_type;
--2.What os the average total historical deposit counts and amounts for all customers?
WITH customer_deposit AS(
  SELECT customer_id,
         COUNT(*) AS deposit_count,
         SUM(txn_amount) AS deposit_amount
  FROM customer_transactions
  WHERE txn_type='deposit'
  GROUP BY customer_id
  )
SELECT AVG(deposit_count) AS avg_deposit_cnt,
       AVG(deposit_amount) AS avg_deposit_amt
FROM customer_deposit;
--For each month,how many Data Bank customers make more than 1 deposit and either 1 purchase or 1 withdrawal in a single month?
WITH monthly AS(
  SELECT EXTRACT(MONTH FROM txn_date) AS month,
         customer_id,
         SUM(CASE WHEN txn_type = 'deposit' THEN 1 ELSE 0 END) AS deposit_count,
         SUM(CASE WHEN txn_type = 'purchase' THEN 1 ELSE 0 END) AS purchase_count,
         SUM(CASE WHEN txn_type = 'withdrawal' THEN 1 ELSE 0 END) AS withdrawal_anount
  FROM customer_transactions
  GROUP BY month,customer_id
  )
SELECT month,
       COUNT(DISTINCT customer_id) AS active_customer
FROM monthly
WHERE deposit_count >= 1
 AND (purchase_count >=1 OR withdrawal_count >= 1)
GROUP BY month
ORDER BY month ASC;
--4.What is the closing balance for each customer at the end of month?
SELECT DISTINCT(txn_type) FROM customer_transactions;
--Turns out there're only three types(deposit,purchase,withdrawal)
SELECT customer_id,
       EXTRACT(MONTH FROM txn_date) AS txn_month,
       SUM(CASE WHEN txn_type = 'deposit' THEN + txn_amount ELSE - txn_amount) AS balance 
FROM customer_transactions
GROUP BY 1,2
ORDER BY 1,2 ASC;
--5.What is the percentage of customers who increase their closing balance by more than 5%
-- the current ones >= the previos ones * 1.05
--I'm honestly clueless about this question yet.

      
