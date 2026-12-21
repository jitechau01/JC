# Telco data pipeline on Snowflake

End-to-end pipeline: source files -> AWS S3 -> Snowpipe -> RAW -> STAGING -> CURATED -> reporting views.

| Folder | Purpose |
| --- | --- |
| `.github/workflows` | CI/CD pipelines (GitHub Actions) for DEV, UAT, PROD |
| `snowflake/account` | Account-level objects: roles, users, warehouses, resource monitors, integrations, grants |
| `snowflake/databases/TELCO/schemas/<SCHEMA>/<object type>` | Database, schemas and every object (tables, views, procedures, functions, stages, pipes, streams, tasks, policies) |
| `dbt/` | dbt models: staging -> intermediate -> marts |
| `airflow/` | Airflow DAGs that orchestrate ingestion and dbt runs |
| `ingestion/` | Python code that pulls source data and lands it in S3 |
| `infra/` | Terraform and IAM policies for AWS and Snowflake |
| `config/` | Per-environment settings (dev, uat, prod) |
| `data/sample` | Small sample files for local testing |
| `tests/` | Unit tests and data quality checks |
| `scripts/` | Helper and deploy scripts |
| `docs/` | Architecture, runbook, naming standards |

Branches: `DEV` -> `UAT` -> `PROD`, with feature branches from DEV.

Prepared By: Jitendra Chauhan, Connect: +918368258062, jitechau01@gmail.com
