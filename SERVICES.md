# Self-Hosted AI Automation Stack with n8n

[![Docker](https://img.shields.io/badge/Docker-Containers-blue)](https://www.docker.com/)
[![n8n](https://img.shields.io/badge/n8n-Automation-orange)](https://n8n.io/)
[![Open-Source](https://img.shields.io/badge/Open--Source-Yes-brightgreen)](https://github.com/)

This repository provides a **fully self-hosted AI automation ecosystem** for small businesses.  
It integrates **n8n workflow automation** with a suite of AI services covering **LLMs, embeddings, OCR, NLP, audio, agents, RAG pipelines, and analytics**.  
All tools are open-source or self-hosted, ensuring privacy, flexibility, and low operational costs.

---

## 🖥️ Hardware Requirements

The self-hosted AI stack is designed for small and medium businesses. Hardware needs depend on the number of users, size of models, and workflow complexity. Below is an estimated guide for CPU, RAM, storage, and bandwidth.

---

### 1️⃣ Core Services

| Service | CPU | RAM | Disk | Notes |
|---------|-----|-----|------|-------|
| n8n | 2 cores | 4–8 GB | 10–20 GB | Depends on workflow complexity |
| PostgreSQL + pgvector | 2 cores | 4–8 GB | 50 GB | Stores workflows and vector embeddings |
| Qdrant / Milvus | 2–4 cores | 8–16 GB | 50–100 GB | Vector DB for semantic search |

---

### 2️⃣ Large Language Models (LLMs)

| Model | CPU | RAM | Disk | Notes |
|-------|-----|-----|------|-------|
| Ollama / LLaMA 3 (13B) | 4–8 cores (GPU optional) | 16–32 GB | 20–50 GB | GPU recommended for fast inference |
| MPT / Falcon 7B | 4–8 cores | 16–32 GB | 20–50 GB | Instruction-tuned models |
| GPT4All (small) | 2 cores | 4–8 GB | 5–10 GB | CPU-friendly offline models |
| DeepSeek-Coder / R1 | 4 cores | 16–32 GB | 20–40 GB | GPU recommended for reasoning/code generation |

---

### 3️⃣ Embeddings & Vector Models

| Service | CPU | RAM | Disk | Notes |
|---------|-----|-----|------|-------|
| Instructor / MiniLM / SentenceTransformers | 2–4 cores | 4–8 GB | 10–20 GB | CPU-friendly embeddings |
| CLIP / OpenCLIP | 2–4 cores | 8 GB | 10 GB | GPU recommended for large images |
| pgvector | 0.5–1 cores | 1–2 GB | Shared with Postgres | Lightweight extension |

---

### 4️⃣ Document & OCR

| Service | CPU | RAM | Disk | Notes |
|---------|-----|-----|------|-------|
| EasyOCR | 2–4 cores | 4–6 GB | 2–5 GB | GPU optional for speed |

---

### 5️⃣ Speech & Audio

| Service | CPU | RAM | Disk | Notes |
|---------|-----|-----|------|-------|
| Coqui TTS / VALL-E Mini | 2–4 cores | 4–8 GB | 5–10 GB | CPU is sufficient for small tasks |

---

### 6️⃣ RAG & Agent Workflows

| Service | CPU | RAM | Disk | Notes |
|---------|-----|-----|------|-------|
| SimplyRetrieve | 2 cores | 4 GB | 10 GB | Depends on document storage size |
| OnPrem.LLM Toolkit | 2–4 cores | 8–16 GB | 20–50 GB | RAG pipelines and embeddings |
| LangChain API / Agents | 2–4 cores | 4–8 GB | 5–10 GB | Multi-step agent workflows |

---

### 7️⃣ Monitoring & Analytics

| Service | CPU | RAM | Disk | Notes |
|---------|-----|-----|------|-------|
| Prometheus | 1 core | 2 GB | 5–10 GB | Metrics collection |
| Grafana | 1 core | 2 GB | 5 GB | Visualization dashboards |
| Metabase | 2 cores | 4 GB | 10–20 GB | Business dashboards |

---

### 8️⃣ Bandwidth

- Most services communicate internally (container-to-container), so external bandwidth needs are low.  
- External bandwidth mainly for:
  - n8n web access  
  - Downloading models initially (~5–50 GB per model)  
  - API requests from outside  
- Recommended: **50–100 Mbps** for SMB deployment with multiple users.

---

### 9️⃣ Total Estimated Resources

| Configuration | CPU | RAM | Disk | GPU |
|---------------|-----|-----|------|-----|
| Small-Medium (CPU-only) | 16–24 cores | 64–128 GB | 300–500 GB | Optional, for small workloads |
| GPU-enhanced | 16–24 cores + 1–2x 24 GB GPUs | Shared with CPU RAM | 300–500 GB | Recommended for LLM inference, OCR, and CLIP |

> 💡 **Tip:** Start with smaller models like GPT4All or MiniLM to reduce RAM and CPU usage. Use volumes to persist models and avoid re-downloading.






## 🚀 Core Automation

- **[n8n](https://n8n.io/)** – Workflow automation hub for orchestrating AI services and external APIs.  
- **[PostgreSQL](https://www.postgresql.org/)** – Relational database for workflows, credentials, and vector storage (pgvector).

---

## 🧠 Large Language Models (LLMs)

- **Ollama** – Pre-trained LLMs for chat, summarization, and content generation.  
- **MPT (MosaicML)** – Instruction-tuned open-source LLM for multi-turn chat.  
- **Falcon 7B / 40B** – High-quality text generation for customer support, chatbots, and content.  
- **GPT4All** – Offline-friendly small LLMs for lightweight automation.  
- **DeepSeek** – Code generation, reasoning, and natural language processing.

---

## 🔍 Embeddings & Semantic Search

- **Instructor / MiniLM / SentenceTransformers** – Semantic embeddings for document search and RAG pipelines.  
- **pgvector** – Lightweight Postgres extension for storing embeddings without an extra vector database.  
- **Qdrant** – Vector database for fast semantic search and retrieval.  
- **Milvus** – Scalable vector database for large embeddings.

---

## 📄 Document & OCR Processing

- **EasyOCR** – Multi-language OCR engine for high-accuracy text extraction.  
- **CLIP** – Connects images and text via embeddings for search and content understanding.

---

## ✍️ NLP & Text Analysis

- **NER / BERT / DistilBERT** – Named entity recognition, sentiment analysis, and text classification.  
- **MarianMT** – Translation models for multilingual automation pipelines.

---

## 🎤 Speech & Audio
- **Coqui TTS / VALL-E Mini** – Text-to-speech models for generating voice outputs.

---

## 🧩 RAG & Agent Workflows

- **SimplyRetrieve** – Self-hosted retrieval-augmented generation for documents.  
- **OnPrem.LLM Toolkit** – Private RAG/document intelligence pipelines.  
- **LangChain API / Agents** – Multi-step workflow orchestration and agent reasoning.  
- **NeMo Guardrails** – Safety layer for LLM outputs.

---

## 📊 Monitoring & Analytics

- **Prometheus** – Metrics collection for monitoring containers and workflows.  
- **Grafana** – Visual dashboards and alerting for system metrics.  
- **Metabase** – Business analytics and dashboards from Postgres data.

---

## ✅ Summary

This stack enables small businesses to build **end-to-end AI workflows** covering:

- Chatbots, text generation, and summarization  
- Semantic search and RAG pipelines  
- Document/image OCR and NLP tasks  
- Speech transcription and TTS  
- Multi-step agent automation  
- Monitoring, visualization, and business analytics  

All services are **self-hosted, open-source**, and fully integrated with **n8n**.

---

## 📦 Getting Started

1. Clone the repository:

```bash
git clone https://github.com/your-repo/self-hosted-ai-starter-kit.git
cd self-hosted-ai-starter-kit
```


# Docker images

``` 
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
```

# Docker with pull command

```
docker pull n8nio/n8n:latest
docker pull ollama/ollama:latest
docker pull milvusdb/milvus:master-20250916-3e0d77eb-gpu-amd64
docker pull bentoml/quickstart:latest
docker pull searxng/searxng:latest
docker pull prom/prometheus:latest
docker pull grafana/grafana:latest
docker pull dustynv/llama_cpp:b5283-r36.4-cu128-24.04
docker pull habx/scalyr-tool:latest
docker pull premai/llm-cli:latest
docker pull opea/guardrails-bias-detection:1.3
docker pull langchain/langchain:0.1.0
docker pull metabase/metabase:latest
docker pull qpair/mpt-backend:latest
docker pull falcosecurity/falco:latest
docker pull runpod/gpt4all:ui-0.0.4
docker pull challisa/easyocr:latest
docker pull ai4all/clip:latest
docker pull mcr.microsoft.com/azure-cognitive-services/textanalytics/ner:latest
docker pull ghcr.io/coqui-ai/tts:latest
docker pull mdelapenya/deepseek-coder:latest-1.3b
docker pull postgres:16-alpine
docker pull qdrant/qdrant:dev
docker pull ollama/ollama:rocm
docker pull ddosify/text-embeddings-inference:cpu-1.6.0

```
8888

# Container internal and externa url
| Service | Internal | External |
|---------------|---------|---------|
| Grafna | http://grafana:3001 | http://168.220.237.59:3001 |  
| Prometheus | http://prometheus:9090 | http://168.220.237.59:9090 |
| Searxng | http://searxng:8888 | http://168.220.237.59:8888 |
| Metabase | http://metabase:3002 | http://168.220.237.59:3002 |
| Ollama | http://ollama:11434 | http://168.220.237.59:11434 |
| Qdrant | http://qdrant:6333 | http://168.220.237.59:6333 |