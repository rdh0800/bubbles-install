# bubbles

Що купити додому, скільки це коштує і які гроші на це відкладено. Для одного або двох. Працює на вашому
NAS, дані лишаються вдома.

[English](README.md) · **Українська**

## Встановлення на Synology

Потрібна DSM 7.2 або новіша. Назви кнопок — як в англійській DSM.

1. Відкрийте **Package Center** і встановіть **Container Manager**.

2. Відкрийте **Container Manager** → **Project** → **Create** і заповніть:
   - **Project name**: `bubbles`
   - **Path**: натисніть **Set Path**, відкрийте папку `docker`, натисніть **Create folder**, назвіть її
     `bubbles` і виберіть
   - **Source**: **Create docker-compose.yml**

3. Скопіюйте цей текст у порожнє поле, весь, і нічого не змінюйте:

   ```yaml
   services:
     bubbles:
       image: ghcr.io/rdh0800/bubbles:latest
       pull_policy: always
       restart: unless-stopped
       network_mode: host
       volumes:
         - .:/app
   ```

4. Натисніть **Next**, вебпортал не вмикайте, натисніть **Next** і **Done**. Зачекайте, поки `bubbles` у
   списку стане зеленим.

5. Відкрийте адресу вашої DSM, але з `http://` на початку і `:7347` наприкінці. Якщо DSM —
   `http://192.168.1.10:5000`, то bubbles — `http://192.168.1.10:7347`. Виберіть ім'я та PIN.

Браузер напише «Незахищено». Удома це нормально, поки роутер не пускає інтернет у вашу мережу, а роутери
так і працюють. **Не відкривайте на роутері порт 7347**, а поза домом користуйтеся VPN.

## Оновлення

Про нову версію застосунок каже в меню.

1. **Container Manager** → **Project** → `bubbles` → **Action** → **Stop**.
2. **Action** → **Build**. Якщо після цього проєкт не зелений: **Action** → **Start**.

Дані лишаються. **Не натискайте Clean і Delete**: вони не для оновлення.

## Далі

- [HTTPS і значок на телефоні](docs/uk/https.md)
- [Резервні копії та перенесення на інший сервер](docs/uk/backups.md)
- [Часті проблеми та забутий PIN](docs/uk/problems.md)
- [Налаштування](docs/uk/settings.md)
- [Встановлення на Linux](docs/uk/linux.md) · [Встановлення на QNAP](docs/uk/qnap.md)
