**## Storage Systems**



**For this system, multiple storage solutions are used based on the requirements. PostgreSQL is used for transactional data such as patient records because it ensures strong consistency and reliability. A Data Lake is used to store raw data from ICU devices and logs because it can handle large volumes of structured and unstructured data. A Data Warehouse is used for reporting and analytics such as monthly hospital reports. A Vector Database is used to store embeddings of patient history and medical documents to enable semantic search for doctors.**



**## OLTP vs OLAP Boundary**



**The OLTP system includes PostgreSQL, where real-time patient data is stored and updated. The OLAP system begins at the Data Warehouse, where cleaned and transformed data is used for reporting and analytics. The boundary between OLTP and OLAP is the ETL process, which transfers data from transactional systems to analytical systems.**



**## Trade-offs**



**One major trade-off in this system is between consistency and performance. Real-time systems require fast data processing, while analytical systems require accurate and consistent data. To balance this, streaming tools like Kafka can be used for real-time ingestion, and batch processing can be used for analytics. Caching and indexing can also help improve performance without compromising consistency.**

