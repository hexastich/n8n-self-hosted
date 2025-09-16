# Self-Hosted AI Automation Stack with n8n

[![Docker](https://img.shields.io/badge/Docker-Containers-blue)](https://www.docker.com/)
[![n8n](https://img.shields.io/badge/n8n-Automation-orange)](https://n8n.io/)
[![Open-Source](https://img.shields.io/badge/Open--Source-Yes-brightgreen)](https://github.com/)

This repository provides a **fully self-hosted AI automation ecosystem** for small businesses.  
It integrates **n8n workflow automation** with a suite of AI services covering **LLMs, embeddings, OCR, NLP, audio, agents, RAG pipelines, and analytics**.  
All tools are open-source or self-hosted, ensuring privacy, flexibility, and low operational costs.

---

## 🚀 Core Automation

- **[n8n](https://n8n.io/)** – Workflow automation hub for orchestrating AI services and external APIs.  
- **[PostgreSQL](https://www.postgresql.org/)** – Relational database for workflows, credentials, and vector storage (pgvector).

---

## 🧠 Large Language Models (LLMs)

- **Ollama** – Pre-trained LLMs for chat, summarization, and content generation.  
- **MPT (MosaicML)** – Instruction-tuned open-source LLM for multi-turn chat.  
- **Falcon 7B / 40B** – High-quality text generation for customer support, chatbots, and content.  
- **GPT4All** – Offline-friendly small LLMs for lightweight automation.  
- **LLaMA 3** – Instruction-tuned LLM for versatile text generation and summarization.
- **DeepSeek** – Code generation, reasoning, and natural language processing.

---

## 🔍 Embeddings & Semantic Search

- **Instructor / MiniLM / SentenceTransformers** – Semantic embeddings for document search and RAG pipelines.  
- **pgvector** – Lightweight Postgres extension for storing embeddings without an extra vector database.  
- **Qdrant** – Vector database for fast semantic search and retrieval.  
- **Milvus** – Scalable vector database for large embeddings.

---

## 📄 Document & OCR Processing

- **Tesseract OCR** – Extract text from images and scanned documents.  
- **EasyOCR** – Multi-language OCR engine for high-accuracy text extraction.  
- **CLIP** – Connects images and text via embeddings for search and content understanding.

---

## ✍️ NLP & Text Analysis

- **NER / BERT / DistilBERT** – Named entity recognition, sentiment analysis, and text classification.  
- **MarianMT** – Translation models for multilingual automation pipelines.

---

## 🎤 Speech & Audio

- **Whisper** – Speech-to-text transcription from audio recordings or voice messages.  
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
