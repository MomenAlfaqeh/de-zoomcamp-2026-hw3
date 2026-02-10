-- Creating External Table
CREATE OR REPLACE EXTERNAL TABLE `project-624a8da8-5fe5-48b1-aaf.ny_taxi.external_yellow_tripdata`
OPTIONS (
  format = 'PARQUET',
  uris = ['gs://YOUR_BUCKET_NAME/yellow_tripdata_2024-*.parquet']
);

-- Creating Native Table
CREATE OR REPLACE TABLE `project-624a8da8-5fe5-48b1-aaf.ny_taxi.yellow_tripdata_2024` AS
SELECT * FROM `project-624a8da8-5fe5-48b1-aaf.ny_taxi.external_yellow_tripdata`;

-- Question 1: Count records
SELECT COUNT(*) FROM `project-624a8da8-5fe5-48b1-aaf.ny_taxi.yellow_tripdata_2024`;

-- Question 2: Estimated bytes (Note only)
SELECT COUNT(DISTINCT(PULocationID)) FROM `project-624a8da8-5fe5-48b1-aaf.ny_taxi.external_yellow_tripdata`;
SELECT COUNT(DISTINCT(PULocationID)) FROM `project-624a8da8-5fe5-48b1-aaf.ny_taxi.yellow_tripdata_2024`;

-- Question 4: Fare amount = 0
SELECT COUNT(*) FROM `project-624a8da8-5fe5-48b1-aaf.ny_taxi.yellow_tripdata_2024` WHERE fare_amount = 0;

-- Question 5 & 6: Optimized Table (Partitioning & Clustering)
CREATE OR REPLACE TABLE `project-624a8da8-5fe5-48b1-aaf.ny_taxi.yellow_tripdata_2024_optimized`
PARTITION BY DATE(tpep_dropoff_datetime)
CLUSTER BY VendorID AS
SELECT * FROM `project-624a8da8-5fe5-48b1-aaf.ny_taxi.external_yellow_tripdata`;

-- Comparing optimized query
SELECT DISTINCT(VendorID)
FROM `project-624a8da8-5fe5-48b1-aaf.ny_taxi.yellow_tripdata_2024_optimized`
WHERE tpep_dropoff_datetime BETWEEN '2024-03-01' AND '2024-03-15';
