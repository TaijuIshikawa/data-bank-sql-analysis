--1.How many unique node are there on the Data Bank System?
SELECT COUNT(DISTINCT node_id) AS unique_nodes
FROM customer_nodes;
--2.What is the number of nodes per region?
SELECT r.region_name,
       COUNT(c.node_id) AS regional_node_count
FROM regions AS r
INNER JOIN customer_nodes AS c
ON r.region_id=c.region_id
GROUP BY r.region_name;
--3.How many customers are allocated to each region?
SELECT r.region_name,
       COUNT(c.customer_id) AS amount_of_customer_per_region
FROM regions AS r
INNER JOIN customer_nodes AS c
ON r.region_id=c.region_id
GROUP BY r.region_name 
ORDER BY r.region_id ASC;
--4.How many days on average are customers reallocated to different node?
SELECT ROUND(AVG(TIMEDIFF(end_date,start_date)),2) AS avg_duration
FROM customer_nodes
WHERE start_date IS NOU NULL
 AND end_date IS NOT NULL,
 AND end_date <= CURRENT_DATE
 AND end_date > start_date;
--5.What is the median 80th and 95th percentile for this same reallocation days metric for each region?
WITH reallocation_duration AS(
  SELECT r.region_name,
         (c.end_date-c.start_date) AS duration
  FROM regions AS r
  INNER JOIN customer_nodes AS c
  ON r.region_id=c.region_id
  WHERE start_date IS NOU NULL
 AND end_date IS NOT NULL,
 AND end_date <= CURRENT_DATE
 AND end_date > start_date)
SELECT region_name,
       PERCENTILE_CONT(0.5) WITHIN GROUP(ORDER BY duration) AS median_date 
FROM reallocation_duration
GROUP BY region_name;
