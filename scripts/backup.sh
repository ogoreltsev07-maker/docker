#!/bin/bash
set -e

BACKUP_DIR="/backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
FILENAME="backup_${TIMESTAMP}.sql.gz"
RETENTION_DAYS=7

echo "=========================================="
echo "  Начало создания бэкапа"
echo "  Время: $(date)"
echo "=========================================="

# Папка /backups уже смонтирована через volume, проверяем её наличие
if [ ! -d "${BACKUP_DIR}" ]; then
    echo "[backup] Ошибка: директория ${BACKUP_DIR} не существует!"
    exit 1
fi

echo "[backup] Создание дампа базы данных..."
mysqldump -u root -p"${MYSQL_ROOT_PASSWORD}" --all-databases --single-transaction --routines --triggers --events | gzip > "${BACKUP_DIR}/${FILENAME}"

if [ $? -eq 0 ]; then
    BACKUP_SIZE=$(du -h "${BACKUP_DIR}/${FILENAME}" | cut -f1)
    echo "[backup] Бэкап создан: ${FILENAME} (${BACKUP_SIZE})"
else
    echo "[backup] Ошибка при создании бэкапа!"
    exit 1
fi

echo "[backup] Удаление бэкапов старше ${RETENTION_DAYS} дней..."
find ${BACKUP_DIR} -name "backup_*.sql.gz" -type f -mtime +${RETENTION_DAYS} -delete

echo "=========================================="
echo "  Бэкап успешно завершен"
echo "=========================================="