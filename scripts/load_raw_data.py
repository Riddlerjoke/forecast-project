import pandas as pd
import psycopg2
from pathlib import Path
from psycopg2.extras import execute_values


DB_CONFIG = {
    "host": "localhost",
    "port": 5432,
    "dbname": "forecast20",
    "user": "forecast_user",
    "password": "forecast_pass",
}


PROJECT_ROOT = Path(__file__).resolve().parents[1]
DATA_DIR = PROJECT_ROOT / "data" / "raw"


def load_csv_to_table(csv_path, table_name, columns):
    df = pd.read_csv(csv_path)

    df = df[columns]

    rows = [tuple(row) for row in df.to_numpy()]

    insert_query = f"""
        INSERT INTO {table_name} ({", ".join(columns)})
        VALUES %s
    """

    with psycopg2.connect(**DB_CONFIG) as conn:
        with conn.cursor() as cur:
            execute_values(cur, insert_query, rows)
        conn.commit()

    print(f"{len(rows)} lignes chargées dans {table_name}")


def main():
    infoclimat_columns = [
        "source_name",
        "station_code_source",
        "station_name_source",
        "observation_ts_source",
        "temperature",
        "humidity",
        "pressure",
        "wind_speed",
        "wind_gust",
        "wind_direction",
        "precipitation",
        "dew_point",
    ]

    wu_columns = [
        "source_name",
        "station_code_source",
        "station_name_source",
        "observation_ts_source",
        "temperature",
        "humidity",
        "pressure",
        "wind_speed",
        "wind_gust",
        "wind_direction",
        "precipitation",
        "solar_radiation",
        "uv_index",
    ]

    load_csv_to_table(
        DATA_DIR / "infoclimat_sample.csv",
        "raw.infoclimat_observations",
        infoclimat_columns,
    )

    load_csv_to_table(
        DATA_DIR / "weatherunderground_sample.csv",
        "raw.weatherunderground_observations",
        wu_columns,
    )


if __name__ == "__main__":
    main()