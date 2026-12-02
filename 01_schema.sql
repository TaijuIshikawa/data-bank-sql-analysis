--create a table named regions
CREATE TABLE regions(
  region_id INT PRIMARY KEY,
  region_name VARCHAR(10) NOT NULL
  );
--create a table named customer_nodes
CREATE TABLE customer_nodes(
  customer_id INT PRIMARY KEY,
  region_id INT,
  node_id INT NOT NULL,
  start_date DATE,
  end_date DATE,
  FOREIGN KEY(region_id) REFERENCES regions(region_id)
  );
--create a table named customer_transactions
CREATE TABLE customer_transactions(
  customer_id INT,
  txn_date DATE NOT NULL,
  txn_type VARCHAR(15) NOT NULL,
  txn_amount INT NOT NULL,
  FOREIGN KEY(customer_if) REFERENCES customer_nodes(customer_id)
  );
