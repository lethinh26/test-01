#!/bin/sh
# Mục 4.1.3 – chạy PostgreSQL bằng image có sẵn. Viết lệnh bên dưới.
# Script phải chạy được nhiều lần liên tiếp mà không lỗi.
docker rm -f db-thu 2>/dev/null || true

docker volume create pgdata-thu

docker run -d \
    --name db-thu \
    --restart unless-stopped \
    -p 5433:5432 \
    -v pgdata-thu:/var/lib/postgresql/data \
    -e POSTGRES_DB=shoplite \
    -e POSTGRES_USER=shoplite \
    -e POSTGRES_PASSWORD=thu123 \
    postgres:16-alpine