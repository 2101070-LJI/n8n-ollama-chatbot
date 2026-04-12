#!/bin/bash

echo "=== Local Chatbot Setup ==="

echo "[1/3] Starting Docker containers..."
docker compose up -d

echo "[2/3] Waiting for Ollama to be ready..."
sleep 10

echo "[3/3] Downloading LLaMA models..."
docker exec ollama ollama pull llama3.2
docker exec ollama ollama pull llama3.2:1b

echo ""
echo "=== Setup Complete ==="
echo "n8n:    http://localhost:5678"
echo "Ollama: http://localhost:11434"
echo ""
echo "Chat UI: http://localhost:5678/webhook/chatbot-webhook-001/chat"
