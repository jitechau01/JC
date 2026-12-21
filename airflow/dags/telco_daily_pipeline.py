from datetime import datetime
from airflow import DAG
from airflow.operators.bash import BashOperator

with DAG(
    dag_id="telco_daily_pipeline",
    start_date=datetime(2026, 1, 1),
    schedule="@daily",
    catchup=False,
) as dag:
    ingest = BashOperator(task_id="ingest_to_s3", bash_command="python /opt/airflow/ingestion/src/extract_customers.py")
    dbt_run = BashOperator(task_id="dbt_run", bash_command="cd /opt/airflow/dbt && dbt run")
    dbt_test = BashOperator(task_id="dbt_test", bash_command="cd /opt/airflow/dbt && dbt test")

    ingest >> dbt_run >> dbt_test
