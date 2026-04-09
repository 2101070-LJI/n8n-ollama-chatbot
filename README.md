# n8n + Ollama Local Chatbot

Docker를 이용한 n8n과 Ollama 연동 로컬 챗봇 구현

## 아키텍처

```
[사용자] → [n8n :5679] → [Ollama :11434] → [Llama 모델]
```

## 서비스 구성

| 서비스 | 이미지 | 포트 | 설명 |
|--------|--------|------|------|
| ollama | ollama/ollama:latest | 11434 | 로컬 LLM 엔진 |
| ollama-init | ollama/ollama:latest | - | 모델 초기 다운로드 |
| n8n | n8nio/n8n:latest | 5679 | 워크플로우 자동화 |

## 사용 모델

- `llama3.2` (3B 파라미터) - 균형 잡힌 성능
- `llama3.2:1b` (1B 파라미터) - 빠른 응답 속도

## 실행 방법

### 1. 컨테이너 시작

```bash
docker compose up -d
```

> **최초 실행 시**: Ollama가 llama 모델을 자동으로 다운로드합니다 (수 분 소요).

### 2. n8n 접속

브라우저에서 http://localhost:5679 접속

### 3. Ollama Credentials 설정

n8n 좌측 메뉴 → Credentials → New Credential → `Ollama API` 선택

| 항목 | 값 |
|------|-----|
| Base URL | `http://ollama:11434` |

### 4. 워크플로우 가져오기

**워크플로우 1: Chat UI 챗봇 (기본)**
- `workflows/ollama_chatbot.json` 임포트
- n8n 내장 Chat UI로 대화

**워크플로우 2: 멀티 모델 API 챗봇**
- `workflows/ollama_multi_model_chatbot.json` 임포트
- Webhook API로 다양한 모델 선택 가능

워크플로우 임포트: n8n 우상단 메뉴 → `Import from file`

### 5. Ollama 워크플로우 2 API 테스트

```bash
# llama3.2 모델로 질문
curl -X POST http://localhost:5679/webhook/chat \
  -H "Content-Type: application/json" \
  -d '{"model": "llama3.2", "prompt": "안녕하세요! 자기소개 해주세요."}'

# llama3.2:1b 모델로 질문
curl -X POST http://localhost:5679/webhook/chat \
  -H "Content-Type: application/json" \
  -d '{"model": "llama3.2:1b", "prompt": "Python이란 무엇인가요?"}'
```

## 컨테이너 관리

```bash
# 상태 확인
docker compose ps

# 로그 확인
docker compose logs -f

# Ollama 모델 목록 확인
docker exec ollama ollama list

# 추가 모델 다운로드 (선택사항)
docker exec ollama ollama pull llama3.1:8b

# 컨테이너 중지
docker compose down

# 컨테이너 + 볼륨 삭제 (모델 데이터 포함)
docker compose down -v
```

## GPU 지원 (NVIDIA)

`docker-compose.yaml`에서 GPU 설정 주석 해제:

```yaml
deploy:
  resources:
    reservations:
      devices:
        - driver: nvidia
          count: all
          capabilities: [gpu]
```

## 워크플로우 구조

### 워크플로우 1: Chat Trigger 기반
```
Chat Trigger → Basic LLM Chain ← Ollama Chat Model (llama3.2)
```

### 워크플로우 2: Webhook 기반 멀티 모델
```
Webhook → Extract Input → Call Ollama API → Format Response → Respond
```
