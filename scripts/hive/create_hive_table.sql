CREATE EXTERNAL TABLE nyc_taxi_hive (
VendorID INT , tpep_pickup_datetime TIMESTAMP ,
tpep_dropoff_datetime TIMESTAMP , passenger_count FLOAT ,
trip_distance FLOAT , PULocationID INT ,
DOLocationID INT , payment_type INT , fare_amount FLOAT ,
tip_amount FLOAT , total_amount FLOAT )
ROW FORMAT DELIMITED FIELDS TERMINATED BY ’ , ’
STORED AS TEXTFILE LOCATION ’/ nyc_taxi_data ’;