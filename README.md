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

Le projet comprend des tests automatisés de données :

- vérifications d'unicité

- vérifications de non-nullité

- intégrité référentielle

- validation de la plage de température

- validation de la plage d'humidité

- validation de la plage de pression
- détection des doublons
```
État actuel des tests :

16 tests réussis

0 erreur
```

# Variables d'environnement

Créez un fichier .env en suivant le fichier .env.exemple :
```
POSTGRES_HOST=postgres
POSTGRES_PORT=[numéro du port choisi]
POSTGRES_DB=forecast20
POSTGRES_USER=[nom_du_user]
POSTGRES_PASSWORD=[mot_de_passe]
POSTGRES_SCHEMA_RAW=raw_meltano
```

# Pipeline Steps

> [!IMPORTANT]
> - Ingestion Meltano
> - Chargement brut PostgreSQL
> - Transformations dbt
> - Tests de qualité dbt

# dbt Commands

##### Run transformations
``` bash/
dbt run
```
##### Execute tests
``` bash/
dbt test
```

# Architecture cible AWS

Architecture de déploiement prévue :
```
AWS EC2
    └── Docker Compose
            ├── Meltano/dbt pipeline
            └── PostgreSQL RDS
```
Améliorations futures optionnelles :

- Stockage S3
- Surveillance CloudWatch
- Orchestration Airflow
- Chargement incrémentiel
- Déploiement CI/CD

# Fonctionnalités clés

- Architecture ELT modulaire
- Exécution conteneurisée
- Contrôles automatisés de la qualité des données
- Gestion sécurisée des variables d'environnement
- Infrastructure reproductible
- Bases de données PostgreSQL prêtes pour l'analyse