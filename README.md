# Forecast 2.0 — ELT Weather Data Pipeline

## Aperçu

Forecast 2.0 est un projet d'ingénierie des données conçu pour ingérer, transformer, valider et exposer des données météorologiques destinées aux modèles de prévision de la demande en électricité.

Ce projet simule un pipeline industriel réel de transport d'électricité pour GreenAndCoop, un fournisseur français d'énergies renouvelables.

Le pipeline intègre des sources de données météorologiques hétérogènes provenant :

- des stations météorologiques InfoClimat

- des stations amateurs Weather Underground

L'objectif est de fournir des jeux de données fiables et prêts à l'analyse aux équipes de science des données et d'apprentissage automatique.

---

# Architecture

```text
CSV Sources
    ↓
Meltano (ELT ingestion)
    ↓
PostgreSQL (raw layer)
    ↓
dbt (transformations + tests)
    ↓
Analytics marts

```

# Stack Technique

| Component              | Technology              |
| ---------------------- | ----------------------- |
| Orchestration          | Python                  |
| ELT ingestion          | Meltano                 |
| Database               | PostgreSQL              |
| Data transformation    | dbt                     |
| Data quality           | dbt tests               |
| Containerization       | Docker & Docker Compose |
| Environment management | `.env`                  |
| Cloud target           | AWS (EC2 + RDS)         |

# Structure du projet 
```
forecastproject/
│
├── data/
│   ├── infoclimat_sample.csv
│   └── weatherunderground_sample.csv
│
├── forecast20_meltano/
│   ├── meltano.yml
│   └── .env
│
├── dbt_project/
│   └── forecast20_dbt/
│       ├── models/
│       │   ├── staging/
│       │   └── marts/
│       ├── tests/
│       └── macros/
│
├── dbt_profiles/
│   └── profiles.yml
│
├── scripts/
│   └── run_pipeline.py
│
├── Dockerfile
├── docker-compose.yml
├── requirements.txt
├── .dockerignore
└── .env
```

# Modèle de données
```
# Staging Layer
stg_infoclimat_observations
Normalized InfoClimat weather observations.

stg_weatherunderground_observations
Normalized Weather Underground observations.

# Mart Layer
dim_station
Weather station dimension table.

fct_weather_observation
Centralized weather observations fact table.

fct_data_quality
Data quality and ingestion monitoring metrics.
``` 
# Data Quality Controls

The project includes automated dbt tests:

- uniqueness checks
- not null checks
- referential integrity
- temperature range validation
- humidity range validation
- pressure range validation
- duplicate detection
```
Current test status:

16 tests passed
0 errors
```

# Pipeline Steps

> [!IMPORTANT]
> - Meltano ingestion
> - PostgreSQL raw loading
> - dbt transformations
> - dbt quality tests

# dbt Commands

Run transformations
dbt run
Execute tests
dbt test