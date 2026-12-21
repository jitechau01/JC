# Architecture

Source files -> S3 (landing) -> Snowpipe -> RAW -> dbt staging -> dbt marts (CURATED) -> views / BI

Orchestration: Airflow. Deployment: GitHub Actions + schemachange (Snowflake objects) + dbt.
