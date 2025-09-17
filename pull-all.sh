#!/bin/bash
# chmod +x pull-all.sh
# ./pull-all.sh
set -e  # exit immediately if any command fails

images=(
  n8nio/n8n:latest
  ollama/ollama:latest
  milvusdb/milvus:master-20250916-3e0d77eb-gpu-amd64
  bentoml/quickstart:latest
  searxng/searxng:latest
  prom/prometheus:latest
  grafana/grafana:latest
  dustynv/llama_cpp:b5283-r36.4-cu128-24.04
  habx/scalyr-tool:latest
  premai/llm-cli:latest
  opea/guardrails-bias-detection:1.3
  langchain/langchain:0.1.0
  metabase/metabase:latest
  qpair/mpt-backend:latest
  falcosecurity/falco:latest
  runpod/gpt4all:ui-0.0.4
  challisa/easyocr:latest
  ai4all/clip:latest
  mcr.microsoft.com/azure-cognitive-services/textanalytics/ner:latest
  ghcr.io/coqui-ai/tts:latest
  mdelapenya/deepseek-coder:latest-1.3b
  postgres:16-alpine
  qdrant/qdrant:dev
  ollama/ollama:rocm
  ddosify/text-embeddings-inference:cpu-1.6.0
)

for img in "${images[@]}"; do
  echo "Pulling $img ..."
  docker pull "$img"
done

echo "✅ All images pulled successfully."
