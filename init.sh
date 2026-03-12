#!/bin/bash
# Airflow DB 초기화
airflow db init

# 깃 초기화 및 더미 DAG 생성
mkdir -p /opt/airflow/dags
cd /opt/airflow/dags
git init

# --- 이 부분을 추가하세요 ---
git config --global user.email "jasonkwak201@douzone.com"
git config --global user.name "jasonkwak201"
# -------------------------

echo "print('Slow Job')" > slow_job.py
git add . && git commit -m "initial commit"

# 가짜 로그 생성 (에러 유도)
mkdir -p /opt/airflow/logs/dag_id=slow_job
echo "ERROR: Shuffle exchange took too long. Memory limit exceeded." > /opt/airflow/logs/dag_id=slow_job/error.log
