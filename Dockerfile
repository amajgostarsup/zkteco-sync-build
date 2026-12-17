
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
    && python -m pip install --no-cache-dir \
       "fastapi>=0.110.0" \
       "uvicorn[standard]>=0.27.0" \
       "sqlalchemy>=2.0.0" \
       "pymysql>=1.1.0" \
       "pyzk>=0.9" \
       "python-dotenv>=1.0.0" \
       "psycopg2-binary>=2.9.11" \
       "pyodbc>=5.3.0" \
       "aiofiles>=23.0.0" \
       "httpx>=0.28.1" \
       "apscheduler>=3.11.2" \
       "argon2-cffi>=25.1.0" \
       "cryptography>=43" \
    && python scripts/fetch_frontend.py


RUN useradd --system --create-home --uid 10001 bioattend \
    && chown -R bioattend:bioattend /app

USER bioattend

ENV APP_HOST=0.0.0.0 \
    APP_PORT=8000 \
    APP_ENV=production

EXPOSE 8000

CMD ["python", "run.py"]
