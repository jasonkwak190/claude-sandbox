#!/bin/bash
echo "티켓 감지기 가동 중..."

while true; do
  # 1. 티켓 폴더 감시
  TICKET=$(ls /opt/airflow/tickets/*.txt 2>/dev/null | head -n 1)
  
  if [ -n "$TICKET" ]; then
    echo "🚨 새 티켓 발견: $TICKET"
    
    # 2. Claude Code 실행 (비대화형 모드)
    # --auto-approve 플래그는 위험할 수 있으니 테스트 시 주의
    claude -y "Analyze the ticket in $TICKET, check the logs in /opt/airflow/logs, fix the DAG in /opt/airflow/dags to optimize performance, and git commit the changes."
    
    # 3. 처리된 티켓 보관
    mv "$TICKET" "${TICKET}.done"
    echo "✅ 작업 완료. 다음 티켓 대기 중..."
  fi
  sleep 5
done
