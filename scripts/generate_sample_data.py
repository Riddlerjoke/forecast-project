import pandas as pd
from pathlib import Path

# Créer le dossier cible
output_dir = Path("../data/raw")
output_dir.mkdir(parents=True, exist_ok=True)

# ==============================
# InfoClimat
# ==============================
infoclimat_data = [
    ["InfoClimat", "BERGUES", "Bergues", "2026-02-01 10:00:00", 6.2, 81, 1015, 18, 25, 220, 0.0, 3.1],
    ["InfoClimat", "BERGUES", "Bergues", "2026-02-01 10:10:00", 6.4, 80, 1015, 20, 28, 225, 0.0, 3.2],
    ["InfoClimat", "HAZEBROUCK", "Hazebrouck", "2026-02-01 10:00:00", 5.9, 84, 1014, 16, 24, 210, 0.2, 3.0],
    ["InfoClimat", "LILLELESQUIN", "Lille-Lesquin", "2026-02-01 10:00:00", 6.0, 82, 1016, 19, 27, 230, 0.0, 3.3],
]

infoclimat_columns = [
    "source_name", "station_code_source", "station_name_source",
    "observation_ts_source", "temperature", "humidity", "pressure",
    "wind_speed", "wind_gust", "wind_direction", "precipitation", "dew_point"
]

df_infoclimat = pd.DataFrame(infoclimat_data, columns=infoclimat_columns)
df_infoclimat.to_csv(output_dir / "infoclimat_sample.csv", index=False)

# ==============================
# Weather Underground
# ==============================
wu_data = [
    ["WeatherUnderground", "ICHTEGEM", "Ichtegem", "2026-02-01 10:00:00", 5.8, 85, 1013, 14, 20, 205, 0.1, 110, 1],
    ["WeatherUnderground", "ICHTEGEM", "Ichtegem", "2026-02-01 10:15:00", 5.9, 84, 1013, 15, 21, 210, 0.0, 115, 1],
    ["WeatherUnderground", "LAMADELEINE", "La Madeleine", "2026-02-01 10:00:00", 6.0, 83, 1014, 15, 21, 215, 0.0, 120, 1],
    ["WeatherUnderground", "LAMADELEINE", "La Madeleine", "2026-02-01 10:15:00", 6.1, 82, 1014, 16, 22, 210, 0.0, 130, 1],
]

wu_columns = [
    "source_name", "station_code_source", "station_name_source",
    "observation_ts_source", "temperature", "humidity", "pressure",
    "wind_speed", "wind_gust", "wind_direction", "precipitation",
    "solar_radiation", "uv_index"
]

df_wu = pd.DataFrame(wu_data, columns=wu_columns)
df_wu.to_csv(output_dir / "weatherunderground_sample.csv", index=False)

print("✅ CSV générés dans data/raw/")