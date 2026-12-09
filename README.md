# Контейнеризация СУБД MySQL 8.4 с использованием Docker

Курсовая работа. **Автор:** [Огорельцев Тимур], **Группа:** [СИ142], **2026**

---

## 🚀 Быстрый старт

### 1. Клонирование

```bash
git clone https://github.com/ТВОЙ_ЛОГИН/РЕПОЗИТОРИЙ.git
cd РЕПОЗИТОРИЙ
```

### 2. Создание файла .env

Файл `.env` не коммитится в Git (содержит пароли). Создайте его вручную:

**Windows (PowerShell):**

```powershell
@"
MYSQL_ROOT_PASSWORD=my_strong_password_123
MYSQL_USER=student
MYSQL_PASSWORD=student_pass_456
MYSQL_DATABASE=university_db
TZ=Europe/Moscow
"@ | Out-File -FilePath ".env" -Encoding UTF8
```

**Linux/Mac:**

```bash
cat > .env << EOF
MYSQL_ROOT_PASSWORD=my_strong_password_123
MYSQL_USER=student
MYSQL_PASSWORD=student_pass_456
MYSQL_DATABASE=university_db
TZ=Europe/Moscow
EOF
```

### 3. Запуск

```bash
docker-compose up -d --build
```

### 4. Проверка

```bash
docker ps
```

Контейнер `course_mysql` должен иметь статус **`healthy`**.

---

## 🔌 Подключение к MySQL

**Через CLI:**

```bash
docker exec -it course_mysql mysql -u root -pmy_strong_password_123
```

**Через GUI-клиент** (DBeaver, MySQL Workbench):

| Параметр | Значение |
|----------|----------|
| Host | `localhost` |
| Port | `3307` |
| User | `root` |
| Password | `my_strong_password_123` |
| Database | `university_db` |

---

## 🗄️ База данных `university_db`

| Таблица | Описание |
|---------|----------|
| `students` | Студенты (ФИО, email, дата зачисления, GPA) |
| `courses` | Дисциплины (код, название, кредиты) |
| `grades` | Оценки (связь многие-ко-многим) |

```
STUDENTS (1) ──────< GRADES >────── (1) COURSES
```

---

## 💾 Резервное копирование

**Создать бэкап:**

```bash
docker exec -it -e MYSQL_ROOT_PASSWORD=my_strong_password_123 \
  course_mysql bash /scripts/backup.sh
```

**Восстановить из бэкапа:**

```bash
docker exec -it course_mysql bash -c \
  "zcat /backups/backup_*.sql.gz | mysql -u root -pmy_strong_password_123"
```

Бэкапы сохраняются в папку `./backups/` на хосте, автоматически удаляются копии старше 7 дней.

---

## 🛠️ Основные команды

| Действие | Команда |
|----------|---------|
| Запустить | `docker-compose up -d` |
| Остановить | `docker-compose down` |
| Полный сброс | `docker-compose down -v` |
| Пересобрать | `docker-compose up -d --build` |
| Логи | `docker logs course_mysql` |
| Healthcheck | `docker inspect course_mysql --format='{{.State.Health.Status}}'` |

---

## 📂 Структура проекта

```
├── config/my.cnf           # Конфигурация MySQL
├── init/                   # SQL-скрипты инициализации
│   ├── 01_schema.sql
│   ├── 02_data.sql
│   └── 03_grants.sql
├── scripts/
│   ├── backup.sh           # Скрипт бэкапа
│   └── restore.sh          # Скрипт восстановления
├── backups/                # Резервные копии (не в Git)
├── .env.example            # Шаблон переменных
├── Dockerfile
├── docker-compose.yml
└── README.md
```

---

## 🎯 Технические характеристики

| Параметр | Значение |
|----------|----------|
| MySQL | 8.4 LTS |
| Кодировка | utf8mb4 |
| InnoDB buffer pool | 256 МБ |
| Max connections | 200 |
| Healthcheck | каждые 15с |
| Ротация бэкапов | 7 дней |

---

## 🔒 Безопасность

- Пароли в `.env` (не в Git)
- Принцип наименьших привилегий (пользователь `student`)
- Отключены символические ссылки
- Изоляция контейнера

---

**Автор:** [Имя Фамилия] | **GitHub:** https://github.com/ТВОЙ_ЛОГИН