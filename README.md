# bubbles

A family finance manager for one or two people: what to buy, how much it costs and what money is set
aside for it. It runs at home in one container and works without the internet.

These are the files to install it. Step-by-step instructions, also for a NAS and in Ukrainian, come
with one of the next versions.

## Install on Linux with Docker

```sh
mkdir bubbles && cd bubbles
curl -fsSLO https://raw.githubusercontent.com/rdh0800/bubbles-install/main/compose.yaml
curl -fsSLO https://raw.githubusercontent.com/rdh0800/bubbles-install/main/deploy.sh
chmod +x deploy.sh
./deploy.sh
```

Open `http://<address of the server>:8080`. The app asks for a name and a PIN.

## Settings

Write them into a file `.env` next to `compose.yaml`, one per line, and run `docker compose up -d`.

| Setting | What it is | Without it |
| --- | --- | --- |
| `BUBBLES_PORT` | The port you open in the browser | `8080` |
| `PUID`, `PGID` | Who owns the files in `data`: your numbers from the command `id` | `1000` |
| `TZ` | Your time zone: the nightly backup is made at 3:30 | `Europe/Kyiv` |
| `BUBBLES_BACKUP_DAYS` | How many days a backup is kept | `30` |
| `BUBBLES_PROXY` | The address of nginx or another reverse proxy | none is trusted |
| `BUBBLES_ALLOW` | More networks that may open the app, like `203.0.113.0/24`; `all` lets everyone in | only home networks and VPN |

## Update and go back

```sh
./deploy.sh          # the latest version
./deploy.sh 0.4.0    # exactly this one, also an older one
```

The script makes a backup first. The data stays in the folder `data`.

## Backups

The app makes one every night and before every update. They are in `data/backups`; in the app they are
in Settings: download, restore, upload a file. A folder on another disk survives when this one dies:
see the line about it in `compose.yaml`.

**Moving to another server:** download a backup, install bubbles there, and choose "Restore from a
backup" on its first screen.

## HTTPS

[nginx.conf](nginx.conf) is a ready example. Set `BUBBLES_PROXY` to the address of nginx, or the app
does not know that the page is open over HTTPS.

## A forgotten PIN

The other participant can allow a new one in the app. If nobody can:

```sh
docker compose exec bubbles /bubbles reset-pin
```
