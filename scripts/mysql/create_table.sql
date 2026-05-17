CREATE DATABASE projet;

USE projet;

CREATE TABLE nyc_taxi (
VendorID INT,
tpep_pickup_datetime DATETIME,
tpep_dropoff_datetime DATETIME,
passenger_count FLOAT,
trip_distance FLOAT,
PULocationID INT,
DOLocationID INT,
payment_type INT,
fare_amount FLOAT,
tip_amount FLOAT,
total_amount FLOAT
);