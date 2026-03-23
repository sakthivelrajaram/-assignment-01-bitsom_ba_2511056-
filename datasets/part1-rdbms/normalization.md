\## Anomaly Analysis



\### Insert Anomaly

In the dataset, a new product or customer cannot be added without creating an order entry. For example, a product like "Tablet" cannot be inserted unless an order\_id is present.



\### Update Anomaly

Product and customer details are repeated across multiple rows. For example, "Laptop" appears multiple times with the same price. If the price changes, it must be updated in all rows, leading to inconsistency.



\### Delete Anomaly

Deleting a row may remove important data. For example, if a product appears in only one order and that row is deleted, all information about that product is lost.



\## Normalization Justification



Normalization reduces redundancy and improves data consistency. In the given dataset, customer and product details are repeated multiple times, which can lead to update anomalies. For example, updating the price of a product requires changes in multiple rows, increasing the risk of inconsistency. By dividing the data into separate tables such as Customers, Products, Orders, and OrderItems, we ensure that each piece of information is stored only once. This improves data integrity and makes updates easier. Although a single table may seem simple, it becomes inefficient and error-prone as data grows. Therefore, normalization is necessary for scalable and reliable database design.

