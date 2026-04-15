## sana-keycloak

Этот репозиторий нужен, чтобы **вся команда поднимала Keycloak одинаково**: локально через `docker compose up`, без ручной настройки в админке.

Внутри используется **Keycloak + Postgres** и отдельный контейнер **keycloak-config-cli**, который **автоматически накатывает конфиг** (realm, клиенты, роли и т.п.) при старте.

### Структура

- **`realm-config/`**: файлы конфигурации realm (JSON/YAML), которые применяет `keycloak-config-cli`
- **`theme/`**: каркас кастомной темы (опционально)
- **`docker-compose.yml`**: локальная инфраструктура (Keycloak + Postgres + config-cli)

### Требования

- **Docker Engine** и **Docker Compose v2**

Проверка:

```bash
docker --version
docker compose version
```

### Быстрый старт

Поднять всё одной командой:

```bash
docker compose up -d
```

Открыть Keycloak:

- **Админка**: `http://localhost:8080/`
- **Логин/пароль администратора** (по умолчанию): `admin` / `admin`

Остановить:

```bash
docker compose down
```

Снести данные Postgres (если нужно “с нуля”):

```bash
docker compose down -v
```

### Что будет создано автоматически

После `docker compose up` контейнер `config-cli` применит конфиг из `realm-config/` и создаст:

- **Realm**: `sana-lms`
- **Client (пример)**: `sana-lms-frontend`

Если меняете конфиги, перезапустите `config-cli`:

```bash
docker compose up -d --force-recreate config-cli
```

### Где править конфиг

Основной пример лежит в `realm-config/realm-export.json`.
