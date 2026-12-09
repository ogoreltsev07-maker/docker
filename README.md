# Контейнеризация СУБД MySQL 8.4 с использованием Docker

Курсовая работа. **Автор:** [Огорельцев Тимур], **Группа:** [СИ142], **2026**

---

## 🚀 Быстрый старт

### 1. Клонирование

```bash
git clone https://github.com/ТВОЙ_ЛОГИН/РЕПОЗИТОРИЙ.git
cd РЕПОЗИТОРИЙ

### 2. Создание файла .env
Файл .env не коммитится в Git (содержит пароли). Создайте его вручную:
Windows (PowerShell):

@"
MYSQL_ROOT_PASSWORD=my_strong_password_123
MYSQL_USER=student
MYSQL_PASSWORD=student_pass_456
MYSQL_DATABASE=university_db
TZ=Europe/Moscow
"@ | Out-File -FilePath ".env" -Encoding UTF8

Linux/Mac:

cat > .env << EOF
MYSQL_ROOT_PASSWORD=my_strong_password_123
MYSQL_USER=student
MYSQL_PASSWORD=student_pass_456
MYSQL_DATABASE=university_db
TZ=Europe/Moscow
EOF

### 3. Запуск
docker-compose up -d --build

### 4. Проверка
docker ps

Контейнер course_mysql должен иметь статус healthy.

### Подключение к MySQL
Через CLI:
bash

docker exec -it course_mysql mysql -u root -pmy_strong_password_123

### Резервное копирование
Создать бэкап:
docker exec -it -e MYSQL_ROOT_PASSWORD=my_strong_password_123 \
  course_mysql bash /scripts/backup.sh

Восстановить из бэкапа:
docker exec -it course_mysql bash -c \
  "zcat /backups/backup_*.sql.gz | mysql -u root -pmy_strong_password_123"

Основные команды
Запустить docker-compose up -d
Остановить docker-compose down
Полный сброс docker-compose down -v
Пересобрать docker-compose up -d --build
Логи docker logs course_mysql
Healthcheck docker inspect course_mysql --format='{{.State.Health.Status}}'