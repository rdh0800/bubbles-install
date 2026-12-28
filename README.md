# bubbles

What to buy at home, how much it costs and what money is set aside for it. For one or two people. It
runs on your NAS, and the data stays at home.

**English** · [Українська](README.uk.md)

## Install on Synology

You need DSM 7.2 or later.

1. Open **Package Center** and install **Container Manager**.

2. Open **Container Manager** → **Project** → **Create** and fill in:
   - **Project name**: `bubbles`
   - **Path**: press **Set Path**, open the folder `docker`, press **Create folder**, call it `bubbles`
     and choose it
   - **Source**: **Create docker-compose.yml**

3. Copy this text into the empty field, all of it, and change nothing:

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

4. Press **Next**, leave the web portal off, press **Next** and **Done**. Wait until `bubbles` in the
   list turns green.

5. Open the address of your DSM, but with `http://` and `:7347` at the end. If DSM is
   `http://192.168.1.10:5000`, then bubbles is `http://192.168.1.10:7347`. Choose a name and a PIN.

The browser says "Not secure". At home this is fine as long as your router keeps the internet out of
your network, as routers do. **Do not open the port 7347 on the router**, and away from home use a VPN.

## Update

The app says in its menu that a new version is out.

1. **Container Manager** → **Project** → `bubbles` → **Action** → **Stop**.
2. **Action** → **Build**. If the project is not green after that: **Action** → **Start**.

The data stays. **Do not press Clean or Delete**: they are not for updating.

## More

- [HTTPS and the icon on your phone](docs/en/https.md)
- [Backups and moving to another server](docs/en/backups.md)
- [Common problems and a forgotten PIN](docs/en/problems.md)
- [Settings](docs/en/settings.md)
- [Install on Linux](docs/en/linux.md) · [Install on QNAP](docs/en/qnap.md)
