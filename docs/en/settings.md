# Settings

[Back](../../README.md) · **English** · [Українська](../uk/settings.md)

Everything works without settings. If you need one, add it to the end of the project's text:

```yaml
    environment:
      BUBBLES_PROXY: 192.168.1.5
```

Mind the spaces at the beginning of the lines: four and six. More settings are more lines like the
second one.

- **Synology:** **Container Manager** → **Project** → `bubbles` → **YAML Configurations**. Change the
  text and save it, then **Action** → **Stop**, **Build**.
- **Linux:** the file `compose.yaml`, then `sudo docker compose up -d`.

| Setting | What it is | Without it |
| --- | --- | --- |
| `BUBBLES_PORT` | The port at the end of the address | `7347` |
| `BUBBLES_PROXY` | The address of a reverse proxy on another computer, see [HTTPS](https.md) | only one on this very computer is believed |
| `BUBBLES_ALLOW` | More networks that may open the app, like `203.0.113.0/24`; `all` lets everybody in | only home networks and VPN |
| `BUBBLES_BACKUP_DAYS` | How many days a backup is kept | `30` |
| `BUBBLES_UPDATE_CHECK` | `off`: never look for a new version. It is the only thing the app does on the internet | `on` |
| `TZ` | Your time zone, for the backup at night | `Europe/Kyiv` |
| `PUID`, `PGID` | Whose files are in `data`, as numbers | the owner of the project's folder |

## An exact version

In the line `image:` write a number in place of `latest`, like `ghcr.io/rdh0800/bubbles:0.4.2`. This is
how you go back when a new version does not suit you. One version back works at once, the data stays.

## Why network_mode: host

The app works in the network of the NAS itself. Otherwise Docker may show its own address in place of
everybody's, and the app cannot tell you from a stranger. It works as an ordinary user, not as root, and
there is nothing in its container but the app.
