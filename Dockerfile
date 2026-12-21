# stage 1

FROM python:3.9-slim AS builder

WORKDIR /app/

RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc default-libmysqlclient-dev pkg-config \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt


# stage 2

FROM python:3.9-slim

WORKDIR /app/backend

RUN apt-get update && apt-get install -y --no-install-recommends \
    libmariadb3 curl \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /usr/local/lib/python3.9/site-packages /usr/local/lib/python3.9/site-packages

COPY . /app/backend/

EXPOSE 8000

CMD ["gunicorn", "notes.wsgi", "--bind", "0.0.0.0:8000"]