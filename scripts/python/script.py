import pandas as pd

# Lire parquet
df = pd.read_parquet("yellow_tripdata_2026-01.parquet")

# Garder colonnes utiles seulement
df = df[[
    'VendorID',
    'tpep_pickup_datetime',
    'tpep_dropoff_datetime',
    'passenger_count',
    'trip_distance',
    'PULocationID',
    'DOLocationID',
    'payment_type',
    'fare_amount',
    'tip_amount',
    'total_amount'
]]

# Réduire taille
df = df.head(300000)

# Export CSV
df.to_csv("yellow_taxi_300k.csv", index=False)

print("CSV créé avec succès")
print("Nombre de lignes :", len(df))
