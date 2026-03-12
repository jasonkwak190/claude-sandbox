from airflow import DAG
from airflow.operators.python import PythonOperator
from datetime import datetime

def transfer_task():
    print("데이터 전송 중...")

with DAG(
    'slow_transfer_job',
    start_date=datetime(2026, 1, 1),
    schedule_interval='@daily',
    catchup=False
) as dag:
    task = PythonOperator(
        task_id='transfer_data',
        python_callable=transfer_task
    )
