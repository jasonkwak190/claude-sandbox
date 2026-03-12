FROM apache/airflow:2.10.0

USER root
# Node.js 및 기본 도구 설치
RUN apt-get update && apt-get install -y curl git sudo && \
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs && \
    apt-get clean

# Claude Code CLI 설치
RUN npm install -g @anthropic-ai/claude-code

# 권한 설정
RUN echo "airflow ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER airflow
WORKDIR /opt/airflow
COPY --chown=airflow:root init.sh watcher.sh ./
RUN chmod +x init.sh watcher.sh