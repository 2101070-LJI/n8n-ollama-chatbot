# Local Chatbot - n8n + Ollama

Docker로 로컬에서 실행하는 AI 챗봇. n8n 워크플로우 자동화 + Ollama 로컬 LLM을 결합합니다.

## 구성

- **n8n** - 워크플로우 자동화 플랫폼 (채팅 UI 포함)
- **Ollama** - 로컬 LLM 실행 환경
- **LLaMA 3.2** - Meta 오픈소스 언어 모델

## 요구 사항

- Docker Desktop
- RAM 8GB 이상
- (선택) NVIDIA GPU

## 빠른 시작

```bash
# 1. 클론
git clone https://github.com/spickingerqc-web/local-chatbot.git
cd local-chatbot

# 2. 컨테이너 시작
docker compose up -d

# 3. 모델 다운로드
docker exec ollama ollama pull llama3.2
```

## 접속

| 서비스 | URL |
|--------|-----|
| n8n 대시보드 | http://localhost:5678 |
| Ollama API | http://localhost:11434 |

## 워크플로우 설정

1. http://localhost:5678 접속 후 계정 생성
2. **Credentials** → Add → `Ollama API` → Base URL: `http://ollama:11434`
3. **Workflows** → Import → `workflows/` 폴더의 JSON 파일 임포트

## 워크플로우 종류

- `ollama-chatbot.json` - Chat Trigger + AI Agent (채팅 UI)
- `ollama-multi-model.json` - Webhook 기반 멀티모델 API

## 관리 명령어

```bash
docker compose up -d      # 시작
docker compose down       # 종료
docker compose logs -f    # 로그 확인
docker compose ps         # 상태 확인
```

## GPU 사용 안 할 경우

`docker-compose.yaml`에서 아래 블록 삭제:

```yaml
deploy:
  resources:
    reservations:
      devices:
        - driver: nvidia
          count: all
          capabilities: [gpu]
```
