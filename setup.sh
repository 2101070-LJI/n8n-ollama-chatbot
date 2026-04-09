#!/bin/bash
# n8n + Ollama 초기 설정 스크립트

echo "=== n8n + Ollama 챗봇 설정 ==="
echo ""

# 1. 서비스 시작
echo "[1/4] Docker 컨테이너 시작..."
docker compose up -d ollama
echo "Ollama 헬스체크 대기 중..."

until [ "$(docker inspect -f '{{.State.Health.Status}}' ollama 2>/dev/null)" == "healthy" ]; do
  printf '.'
  sleep 3
done
echo " Ollama 준비 완료!"

docker compose up -d n8n
echo "n8n 시작 중... (15초 대기)"
sleep 15

# 2. 모델 다운로드
echo ""
echo "[2/4] Llama 모델 다운로드..."
echo "  - llama3.2:1b 다운로드 (약 1.3GB)"
docker exec ollama ollama pull llama3.2:1b
echo "  - llama3.2 다운로드 (약 2.0GB)"
docker exec ollama ollama pull llama3.2

echo ""
echo "[3/4] 다운로드된 모델 목록:"
docker exec ollama ollama list

# 3. 상태 확인
echo ""
echo "[4/4] 서비스 상태:"
docker compose ps

echo ""
echo "=========================================="
echo "설정 완료!"
echo ""
echo "다음 단계:"
echo "1. 브라우저에서 http://localhost:5679 접속"
echo "2. n8n 계정 생성 (최초 1회)"
echo "3. Credentials 메뉴에서 Ollama API 추가:"
echo "   - Name: Ollama Local"
echo "   - Base URL: http://ollama:11434"
echo "4. workflows/ 폴더의 JSON 파일을 n8n에 임포트"
echo "5. 워크플로우 활성화 후 채팅 테스트"
echo "=========================================="
