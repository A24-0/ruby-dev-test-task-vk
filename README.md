# Internship API Schema Task (Ruby on Rails)

Реализация тестового задания из репозитория [uchiru/internship-api-schema-task](https://github.com/uchiru/internship-api-schema-task).

## Что реализовано

- Ruby on Rails API + PostgreSQL
- Docker + запуск одной командой `docker compose up`
- Полная реализация эндпоинтов из `openapi.yaml`:
  - `POST /students`
  - `DELETE /students/{user_id}`
  - `GET /schools/{school_id}/classes`
  - `GET /schools/{school_id}/classes/{class_id}/students`
- Выдача токена авторизации в заголовке `X-Auth-Token` при регистрации студента
- Bearer авторизация для удаления студента

## Запуск

1. Собрать и поднять контейнеры:

```bash
docker compose up --build
```

2. API будет доступен по адресу:

```text
http://localhost:3000
```

## Подготовленные данные

При первом запуске создаётся тестовая школа и 2 класса:

- Школа: `Школа N1`
- Классы:
  - `1А`
  - `1Б`

## Проверка API

### 1) Регистрация студента

```bash
curl -i -X POST http://localhost:3000/students \
  -H "Content-Type: application/json" \
  -d '{
    "first_name": "Иван",
    "last_name": "Иванович",
    "surname": "Петров",
    "class_id": 1,
    "school_id": 1
  }'
```

Скопируйте значение заголовка `X-Auth-Token` из ответа.

### 2) Список классов школы

```bash
curl http://localhost:3000/schools/1/classes
```

### 3) Список учеников класса

```bash
curl http://localhost:3000/schools/1/classes/1/students
```

### 4) Удаление студента

```bash
curl -i -X DELETE http://localhost:3000/students/1 \
  -H "Authorization: Bearer <X_AUTH_TOKEN>"
```

## Структура

- `openapi.yaml` — исходная спецификация API
- `docker-compose.yml` — окружение (web + db)
- `app/controllers` — реализация эндпоинтов
- `app/models` — бизнес-модели
- `db/migrate` — структура БД
