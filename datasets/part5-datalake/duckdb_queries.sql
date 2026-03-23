-- Q1:
SELECT * FROM read_csv_auto('customers.csv');

-- Q2:
SELECT * FROM read_json_auto('orders.json');

-- Q3:
SELECT * FROM read_parquet('products.parquet');

-- Q4:
SELECT * 
FROM read_csv_auto('customers.csv') c
JOIN read_json_auto('orders.json') o ON c.customer_id = o.customer_id;