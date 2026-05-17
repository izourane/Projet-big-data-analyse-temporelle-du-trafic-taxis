# Projet Big Data – Analyse du trafic des taxis NYC

## Description

Ce projet consiste à réaliser un pipeline Big Data complet permettant l’analyse temporelle des trajets des taxis de New York.

Le pipeline réalisé est :

MySQL → Sqoop → HDFS → Hive → HBase

L’objectif est d’identifier :
- les heures de pointe,
- les heures creuses,
- les revenus générés,
- les zones les plus actives,
- les comportements temporels du trafic urbain.

---

## Technologies utilisées

- Python
- MySQL
- Hadoop HDFS
- Sqoop
- Hive
- HBase

---

## Dataset

Dataset officiel NYC TLC Yellow Taxi :

https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page

---

## Structure du projet

- scripts/ : scripts SQL, Hive, Sqoop et HBase
- screenshots/ : captures d’écran
- rapport/ : rapport LaTeX et PDF
- presentation/ : présentation PowerPoint

---

## Étapes principales

### 1. Conversion Parquet → CSV

Script Python :
```bash
python3 parquet_to_csv.py
```

### 2. Import MySQL

```sql
source create_table.sql
```

### 3. Import Sqoop

```bash
bash sqoop_import.sh
```

### 4. Création table Hive

```sql
source create_hive_table.sql
```

### 5. Exécution des requêtes Hive

```sql
source requetes_hive.sql
```

### 6. Partie HBase

```bash
start-hbase.sh
hbase shell
```

---

## Membres du groupe

- MAZZI Mouaad
- OUHMAN Abdessamad
- IZOURANE Mohammed