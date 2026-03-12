from airflow import DAG
from airflow.operators.python import PythonOperator
from datetime import datetime
import logging

logger = logging.getLogger(__name__)

BATCH_SIZE = 500


def transfer_task(**context):
    """
    Optimized data transfer task.
    - Processes records in batches to reduce memory pressure
    - Uses logging instead of print for proper Airflow log capture
    - No blocking sleeps or artificial delays
    """
    logger.info("데이터 전송 시작...")

    # Simulate fetching total record count (replace with real DB query)
    total_records = 1000
    transferred = 0

    for offset in range(0, total_records, BATCH_SIZE):
        batch = list(range(offset, min(offset + BATCH_SIZE, total_records)))
        # Replace with actual transfer logic (e.g., bulk insert / API call)
        transferred += len(batch)
        logger.info("배치 전송 완료: %d / %d 건", transferred, total_records)

    logger.info("데이터 전송 완료. 총 %d 건 처리됨.", transferred)


with DAG(
    'slow_transfer_job',
    start_date=datetime(2026, 1, 1),
    schedule_interval='@daily',
    catchup=False,
    max_active_runs=1,
    default_args={
        'retries': 1,
    },
) as dag:
    task = PythonOperator(
        task_id='transfer_data',
        python_callable=transfer_task,
    )
