import subprocess
from pathlib import Path


PROJECT_ROOT = Path(__file__).resolve().parents[1]
DBT_DIR = PROJECT_ROOT / "dbt_project" / "forecast20_dbt"
MELTANO_DIR = PROJECT_ROOT / "forecast20_meltano"


def run_command(command, cwd=None):
    print(f"\nCommande : {command}")

    result = subprocess.run(
        command,
        cwd=cwd,
        shell=True,
        text=True
    )

    if result.returncode != 0:
        raise RuntimeError(f"Erreur pendant : {command}")

    print(f"Succès : {command}")


def main():
    print("\n==============================")
    print("FORECAST 2.0 PIPELINE START")
    print("==============================")

    run_command("meltano install", cwd=MELTANO_DIR)

    run_command("meltano run tap-csv target-postgres", cwd=MELTANO_DIR)

    run_command(
        "dbt run --profiles-dir /app/dbt_profiles",
        cwd=DBT_DIR
    )

    run_command(
        "dbt test --profiles-dir /app/dbt_profiles",
        cwd=DBT_DIR
    )

    print("\n==============================")
    print("PIPELINE TERMINÉ AVEC SUCCÈS")
    print("==============================")


if __name__ == "__main__":
    main()