#!/bin/bash
set -e

PROJECT="test_hw_$$"
PORT=18080
URL="http://127.0.0.1:$PORT"
BACKUP_DIR="/tmp/redis_backup_$$"
STEP="запуск"

cleanup() {
    status=$?
    APP_PORT=$PORT docker compose -p $PROJECT down -v >/dev/null 2>&1 || true
    rm -rf "$BACKUP_DIR"
    if [ $status -ne 0 ]; then
        echo "Ошибка на этапе: $STEP"
        exit $status
    fi
}
trap cleanup EXIT

wait_status() {
    endpoint=$1
    need=$2
    for i in $(seq 1 20); do
        code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 2 "$URL$endpoint" || true)
        if [ "$code" = "$need" ]; then
            return 0
        fi
        sleep 1
    done
    return 1
}

STEP="1. Запуск проекта"
echo "$STEP"
APP_PORT=$PORT docker compose -p $PROJECT up -d --build
wait_status "/readyz" "200"

STEP="2. Проверка начального счётчика и инкремента"
echo "$STEP"
res=$(curl -fsS --max-time 3 "$URL/")
echo "$res" | grep -q '"count": 0'

for i in 1 2 3 4 5; do
    curl -fsS -X POST --max-time 3 "$URL/increment" >/dev/null
done

res=$(curl -fsS --max-time 3 "$URL/")
echo "$res" | grep -q '"count": 5'

STEP="3. Пересоздание контейнера app"
echo "$STEP"
APP_PORT=$PORT docker compose -p $PROJECT up -d --force-recreate --no-deps app
wait_status "/readyz" "200"
res=$(curl -fsS --max-time 3 "$URL/")
echo "$res" | grep -q '"count": 5'

STEP="4. Остановка Redis"
echo "$STEP"
APP_PORT=$PORT docker compose -p $PROJECT stop redis
wait_status "/healthz" "200"
wait_status "/readyz" "503"
post_code=$(curl -s -o /dev/null -w "%{http_code}" -X POST --max-time 3 "$URL/increment")
[ "$post_code" = "503" ]

STEP="5. Запуск Redis обратно"
echo "$STEP"
APP_PORT=$PORT docker compose -p $PROJECT start redis
wait_status "/readyz" "200"
res=$(curl -fsS --max-time 3 "$URL/")
echo "$res" | grep -q '"count": 5'
res=$(curl -fsS -X POST --max-time 3 "$URL/increment")
echo "$res" | grep -q '"count": 6'

STEP="6. Резервная копия Redis"
echo "$STEP"
APP_PORT=$PORT docker compose -p $PROJECT stop app redis
mkdir -p "$BACKUP_DIR"
docker run --rm -v "${PROJECT}_redis_data:/data:ro" -v "$BACKUP_DIR:/backup" alpine tar -czpf /backup/dump.tar.gz -C /data .
[ -s "$BACKUP_DIR/dump.tar.gz" ]

STEP="7. Удаление проекта"
echo "$STEP"
APP_PORT=$PORT docker compose -p $PROJECT down -v

echo "Всё прошло успешно"

