# Common problems and a forgotten PIN

[Back](../../README.md) · **English** · [Українська](../uk/problems.md)

## Where the log is

**Synology:** **Container Manager** → **Container** → the container of bubbles → **Details** → **Log**.
**Linux:** `sudo docker compose logs --tail 50 bubbles`.

When the app cannot start, the last line says why, with a code like E1010.

## The page does not open

- The phone is in the same Wi-Fi, not in a guest network and not on mobile data.
- The address begins with `http://`, not `https://`, and ends with `:7347`.
- The project is green in Container Manager. If not, look into the log.
- If the firewall of DSM is on (**Control Panel** → **Security** → **Firewall**), allow the port 7347 for
  your home network.

## Codes

| Code | What has happened | What to do |
| --- | --- | --- |
| E1008 | The app takes you for somebody from the internet | Connect to the home Wi-Fi or VPN. If the address on the page is from your own network, add it to `BUBBLES_ALLOW`, see [Settings](settings.md) |
| E1009 | Docker or a proxy hides who comes, so the app lets nobody in | Compare the text of the project with the one in the [README](../../README.md): it must have `network_mode: host`. With a proxy see [HTTPS](https.md) |
| E1010 | No right to write into the folder | **File Station** → the folder `docker/bubbles` → **Properties** → **Permission**: its owner needs to read and write. There must be no `:ro` in the text of the project |
| E1011 | The folder is not there | The text of the project must end with `volumes:` and `- .:/app`. An external disk must be connected |
| E1012 | The disk is full | Free some space |
| E1013 | Another program uses the port | Take another one: `BUBBLES_PORT`, see [Settings](settings.md) |
| E5010 | The backup did not work | The disk is full, or the folder of the backups cannot be written |

## A forgotten PIN

Press **Forgot PIN?** in the app: the other participant allows a new one. If there is nobody who can:

- **Synology:** **Container Manager** → **Container** → the container of bubbles → **Action** → **Open
  terminal**. Next to **Create** choose to launch with a command and type `/bubbles reset-pin`.
- **Linux**, in the folder with `compose.yaml`:

```sh
sudo docker compose exec bubbles /bubbles reset-pin
```
