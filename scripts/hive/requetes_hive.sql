--1. Nombre de trajets par heure

SELECT hour(tpep_pickup_datetime) AS heure,
       COUNT(*) AS nb_trajets
FROM nyc_taxi_hive
GROUP BY hour(tpep_pickup_datetime)
ORDER BY heure;

--2. Heures de pointe
SELECT
hour(tpep_pickup_datetime) AS heure,
COUNT(*) AS nb_trajets
FROM nyc_taxi_hive
GROUP BY hour(tpep_pickup_datetime)
ORDER BY nb_trajets DESC
LIMIT 10;

--3. Heures creuses
SELECT
hour(tpep_pickup_datetime) AS heure,
COUNT(*) AS nb_trajets
FROM nyc_taxi_hive
GROUP BY hour(tpep_pickup_datetime)
ORDER BY nb_trajets ASC
LIMIT 10;

--4. Distance moyenne par heure
SELECT
hour(tpep_pickup_datetime) AS heure,
AVG(trip_distance) AS distance_moyenne
FROM nyc_taxi_hive
GROUP BY hour(tpep_pickup_datetime)
ORDER BY heure;

--5. Revenu moyen par heure
SELECT
hour(tpep_pickup_datetime) AS heure,
AVG(total_amount) AS revenu_moyen
FROM nyc_taxi_hive
GROUP BY hour(tpep_pickup_datetime)
ORDER BY heure;

--6. Nombre de trajets par jour
SELECT
to_date(tpep_pickup_datetime) AS jour,
COUNT(*) AS nb_trajets
FROM nyc_taxi_hive
GROUP BY to_date(tpep_pickup_datetime)
ORDER BY jour;

--7. Jour de semaine le plus actif
SELECT
date_format(tpep_pickup_datetime,'EEEE') AS jour,
COUNT(*) AS nb_trajets
FROM nyc_taxi_hive
GROUP BY date_format(tpep_pickup_datetime,'EEEE')
ORDER BY nb_trajets DESC;

--8. Week-end vs semaine
SELECT
CASE
WHEN dayofweek(tpep_pickup_datetime) IN (1,7)
THEN 'Weekend'
ELSE 'Semaine'
END AS type_jour,
COUNT(*) AS nb_trajets
FROM nyc_taxi_hive
GROUP BY
CASE
WHEN dayofweek(tpep_pickup_datetime) IN (1,7)
THEN 'Weekend'
ELSE 'Semaine'
END;

--9. Zones les plus actives
SELECT
PULocationID,
COUNT(*) AS nb_trajets
FROM nyc_taxi_hive
GROUP BY PULocationID
ORDER BY nb_trajets DESC
LIMIT 20;

--10. Corrélation trafic / revenu
SELECT
hour(tpep_pickup_datetime) AS heure,
COUNT(*) AS nb_trajets,
AVG(total_amount) AS revenu_moyen
FROM nyc_taxi_hive
GROUP BY hour(tpep_pickup_datetime)
ORDER BY heure;


--11. Analyse jour + heure
SELECT
to_date(tpep_pickup_datetime) AS jour,
hour(tpep_pickup_datetime) AS heure,
COUNT(*) AS nb_trajets
FROM nyc_taxi_hive
GROUP BY
to_date(tpep_pickup_datetime),
hour(tpep_pickup_datetime)
ORDER BY jour, heure;

--12. Analyse nocturne
SELECT
COUNT(*) AS trajets_nuit
FROM nyc_taxi_hive
WHERE hour(tpep_pickup_datetime)
BETWEEN 0 AND 5;

--13. Distance moyenne week-end
SELECT
CASE
WHEN dayofweek(tpep_pickup_datetime) IN (1,7)
THEN 'Weekend'
ELSE 'Semaine'
END AS type_jour,
AVG(trip_distance) AS distance_moyenne
FROM nyc_taxi_hive
GROUP BY
CASE
WHEN dayofweek(tpep_pickup_datetime) IN (1,7)
THEN 'Weekend'
ELSE 'Semaine'
END;

--14. Revenus nocturnes
SELECT
AVG(total_amount) AS revenu_nuit
FROM nyc_taxi_hive
WHERE hour(tpep_pickup_datetime)
BETWEEN 0 AND 5;


--Requête 15 — Revenus totaux par jour
SELECT
to_date(tpep_pickup_datetime) AS jour,
SUM(total_amount) AS revenu_total
FROM nyc_taxi_hive
GROUP BY to_date(tpep_pickup_datetime)
ORDER BY revenu_total DESC;

--Requête 16 — Nombre moyen de passagers par heure
SELECT
hour(tpep_pickup_datetime) AS heure,
AVG(passenger_count) AS moyenne_passagers
FROM nyc_taxi_hive
GROUP BY hour(tpep_pickup_datetime)
ORDER BY heure;


--Requête 17 — Distance maximale par heure
SELECT
hour(tpep_pickup_datetime) AS heure,
MAX(trip_distance) AS distance_max
FROM nyc_taxi_hive
GROUP BY hour(tpep_pickup_datetime)
ORDER BY distance_max DESC;

--Requête 18 — Revenu total par heure
SELECT
hour(tpep_pickup_datetime) AS heure,
SUM(total_amount) AS revenu_total
FROM nyc_taxi_hive
GROUP BY hour(tpep_pickup_datetime)
ORDER BY revenu_total DESC;

--Requête 19 — Top zones la nuit
SELECT
PULocationID,
COUNT(*) AS nb_trajets
FROM nyc_taxi_hive
WHERE hour(tpep_pickup_datetime) BETWEEN 0 AND 5
GROUP BY PULocationID
ORDER BY nb_trajets DESC
LIMIT 20;

--Requête 20 — Répartition des paiements
SELECT
payment_type,
COUNT(*) AS nb_paiements
FROM nyc_taxi_hive
GROUP BY payment_type
ORDER BY nb_paiements DESC;

--Requête 21 — Temps moyen des trajets
SELECT
AVG(
(unix_timestamp(tpep_dropoff_datetime)
-
unix_timestamp(tpep_pickup_datetime))/60
) AS duree_moyenne_minutes
FROM nyc_taxi_hive;

--Requête 22 — Durée moyenne par heure
SELECT
hour(tpep_pickup_datetime) AS heure,
AVG(
(unix_timestamp(tpep_dropoff_datetime)
-
unix_timestamp(tpep_pickup_datetime))/60
) AS duree_moyenne
FROM nyc_taxi_hive
GROUP BY hour(tpep_pickup_datetime)
ORDER BY heure;

--Requête 23 — Top zones les plus rentables
SELECT
PULocationID,
AVG(total_amount) AS revenu_moyen
FROM nyc_taxi_hive
GROUP BY PULocationID
ORDER BY revenu_moyen DESC
LIMIT 20;















































0694788307
0690990455




