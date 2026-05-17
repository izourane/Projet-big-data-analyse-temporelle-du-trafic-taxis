sqoop import \
--connect jdbc:mysql://localhost:3306/projet \
--username root \
-P \
--table nyc_taxi \
--columns "VendorID,tpep_pickup_datetime,tpep_dropoff_datetime,passenger_count,trip_distance,PULocationID,DOLocationID,payment_type,fare_amount,tip_amount,total_amount" \
--target-dir /nyc_taxi_data \
--fields-terminated-by ',' \
--num-mappers 1