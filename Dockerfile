FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

# Native tools for OCR and archive inspection
RUN apt-get update && apt-get install -y --no-install-recommends \
    tesseract-ocr \
    p7zip-full \
    && rm -rf /var/lib/apt/lists/*

COPY backend/requirements.txt ./backend/requirements.txt
RUN pip install --upgrade pip && pip install -r backend/requirements.txt

COPY ai_engine ./ai_engine
COPY backend ./backend

RUN mkdir -p database uploads/files uploads/images uploads/documents reports backend/.secrets

EXPOSE 8000

CMD ["sh", "-c", "uvicorn backend.main:app --host 0.0.0.0 --port ${PORT:-8000} --workers 1"]
