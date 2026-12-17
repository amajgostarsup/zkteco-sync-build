
FROM python:3.12-slim-bookworm

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    TZ=Asia/Tehran

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    tzdata \
    unixodbc \
    unixodbc-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

RUN python -m pip install --upgrade pip \
    && python -m pip install . \
    && python scripts/fetch_frontend.py

RUN useradd --system --create-home --uid 10001 bioattend \
    && chown -R bioattend:bioattend /app

USER bioattend

ENV APP_HOST=0.0.0.0 \
    APP_PORT=8000 \
    APP_ENV=production

EXPOSE 8000

CMD ["python", "run.py"]
