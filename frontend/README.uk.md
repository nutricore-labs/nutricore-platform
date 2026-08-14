# Інструкція локальної інтеграції Frontend

Ця інструкція пояснює, як разом запустити поточні NutriCore backend і frontend без необхідності розбиратися у внутрішній структурі мікросервісів.

## Як це працює

- `nutricore-platform` запускає та з'єднує backend-сервіси.
- `nutricore-frontend` запускає React-застосунок.
- Frontend звертається лише до API Gateway за адресою `http://localhost:8080`.
- API Gateway перевіряє захищені запити та направляє їх до потрібного сервісу.

## Передумови

Встанови:

- Git
- Docker Desktop із Docker Compose
- Node.js 20 або новіший
- pnpm 10 або новіший
- JDK 21 (Java 21) — потрібен, щоб зібрати jar-и backend-сервісів. Maven окремо ставити не треба: у кожному сервісі є wrapper `mvnw`.
- Bash через Git Bash, WSL, Linux або macOS

Перед запуском Docker Desktop має працювати.

> **macOS + Homebrew.** Пакет `openjdk@21` встановлюється як keg-only і не потрапляє в PATH автоматично. Перед збіркою jar-ів експортуй `JAVA_HOME` (шлях для Apple Silicon; на Intel — `/usr/local/opt/...`):
>
> ```bash
> export JAVA_HOME=/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home
> export PATH="$JAVA_HOME/bin:$PATH"
> ```

## Структура папок

Клонуй репозиторії поруч один з одним:

```text
NutriCore/
├── nutricore-platform
├── nutricore-api-gateway
├── nutricore-auth-service
├── nutricore-user-service
└── nutricore-frontend
```

Репозиторії залишаються окремими. `nutricore-platform` є єдиною точкою локального запуску backend.

## Збірка backend-сервісів (перед першим запуском)

Dockerfile-и трьох Java-сервісів одностадійні — вони лише копіюють уже зібраний jar із папки `target/` (`COPY target/….jar app.jar`). Тому перед першим запуском (і щоразу після зміни коду backend) збери jar-и всіх трьох сервісів. Скрипт `start-local.sh` цього **не** робить.

```bash
cd nutricore-auth-service && ./mvnw -DskipTests package && cd ..
cd nutricore-user-service && ./mvnw -DskipTests package && cd ..
cd nutricore-api-gateway && ./mvnw -DskipTests package && cd ..
```

Після успішної збірки в кожному сервісі має з'явитися файл `target/nutricore-*-0.0.1-SNAPSHOT.jar`. Лише після цього переходь до запуску.

## Запуск однією командою

У репозиторії платформи виконай:

```bash
./frontend/start-local.sh
```

Скрипт:

1. Перевіряє необхідні репозиторії та інструменти.
2. Створює локальний `.env` із `.env.example`, якщо його ще немає.
3. Збирає та запускає PostgreSQL, Auth Service, User Service і API Gateway.
4. Очікує готовності API Gateway.
5. Встановлює залежності frontend, якщо немає `node_modules`.
6. Запускає Vite у поточному терміналі.

Відкрий:

```text
Frontend: http://localhost:5173
Gateway:  http://localhost:8080
Health:   http://localhost:8080/internal/health/services
```

Натисни `Ctrl+C`, щоб зупинити Vite. Backend зупиняється окремо:

```bash
docker compose down
```

Цю команду потрібно виконувати з `nutricore-platform`.

## Локальний demo-вхід

Стандартний обліковий запис лише для локальної розробки налаштований у `.env.example`:

```text
Email:    nutritionist@nutricore.local
Password: local-demo-password
```

Не використовуй ці дані поза локальною розробкою.

## Налаштування Frontend

Скрипт передає frontend базову адресу API:

```env
VITE_API_BASE_URL=http://localhost:8080
```

Усі захищені запити мають містити:

```http
Authorization: Bearer <accessToken>
```

Актуальний контракт і доступні сценарії описані в [ENDPOINTS.md](ENDPOINTS.md).

## Рекомендований порядок інтеграції

1. Login
2. Поточний користувач (`/auth/me`)
3. Захищені маршрути
4. Dashboard summary
5. Клієнти dashboard та профіль клієнта
6. Найближчі зустрічі
7. Activity та останні нотатки
8. Граничні сценарії refresh token і logout

Meal plans, messenger, notifications, команди для зустрічей і Client Portal поки залишаються заглушками.

## Вирішення проблем

### `localhost:5173` не відкривається

Vite frontend не запущений. Повтори `./frontend/start-local.sh`.

Якщо скрипт не знаходить Node.js або pnpm, перевір їх у тому самому терміналі Git Bash:

```bash
node --version
pnpm --version
```

### Білд падає з `COPY target/….jar: no such file or directory`

Jar-и backend-сервісів не зібрані. Виконай крок [Збірка backend-сервісів](#збірка-backend-сервісів-перед-першим-запуском) для всіх трьох сервісів, потім повтори `./frontend/start-local.sh`.

Якщо `./mvnw` не знаходить Java або скаржиться на версію, перевір JDK 21 у тому самому терміналі:

```bash
java -version
```

### Gateway не стає готовим

Перевір контейнери:

```bash
docker compose ps
docker compose logs api-gateway auth-service user-service postgres
```

### Скрипт повідомляє про відсутній репозиторій

Перевір, що всі п'ять репозиторіїв розташовані поруч, як показано вище, або вкажи інший шлях до frontend:

```bash
FRONTEND_DIR=/path/to/nutricore-frontend ./frontend/start-local.sh
```

За потреби можна вказати інший порт frontend:

```bash
FRONTEND_PORT=5174 ./frontend/start-local.sh
```

Не забудь дозволити відповідний origin у CORS API Gateway.

### Браузер показує CORS-помилку

Переконайся, що frontend працює з origin `http://localhost:5173`. CORS у Gateway має дозволяти саме цей origin. Не обходь CORS прямими запитами до окремих сервісів.

### Інший розробник не може відкрити твій `localhost`

`localhost` завжди означає комп'ютер самого розробника. Поки немає спільного HTTPS dev-середовища, кожен розробник запускає стек локально.
