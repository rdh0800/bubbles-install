# Встановлення на Linux

[Назад](../../README.uk.md) · [English](../en/linux.md) · **Українська**

Комп'ютер або віртуальна машина, що завжди ввімкнені, з 64-бітним процесором: Intel, AMD або ARM, зокрема
Raspberry Pi 4 чи 5.

## Встановлення

**1. Docker.** Якщо команда `docker compose version` показує версію, переходьте далі. Якщо ні, встановіть
його (немає `curl` — `sudo apt install curl`):

```sh
curl -fsSL https://get.docker.com | sudo sh
```

**2. bubbles.** Скопіюйте ці рядки в термінал:

```sh
mkdir bubbles && cd bubbles
curl -fsSLO https://raw.githubusercontent.com/rdh0800/bubbles-install/main/compose.yaml
curl -fsSLO https://raw.githubusercontent.com/rdh0800/bubbles-install/main/deploy.sh
chmod +x deploy.sh
sudo ./deploy.sh
```

Наприкінці з'явиться `Done`. Після перезавантаження застосунок запуститься сам.

**3.** Дізнайтеся адресу комп'ютера: команда `hostname -I`, перше число. Відкрийте
`http://192.168.1.10:7347` зі своїм числом і виберіть ім'я та PIN.

Браузер напише «Незахищено». Удома це нормально, поки роутер не пускає інтернет у вашу мережу. Не
відкривайте на роутері порт 7347, а поза домом користуйтеся VPN.

## Оновлення та повернення назад

```sh
sudo ./deploy.sh          # остання версія
sudo ./deploy.sh 0.4.2    # саме ця, зокрема й старіша
```

Скрипт робить копію, запускає версію і чекає, поки вона запрацює. Якщо не запрацювала, він пише, як
повернутися. Дані лишаються в папці `data`.
