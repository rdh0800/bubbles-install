# Install on Linux

[Back](../../README.md) · **English** · [Українська](../uk/linux.md)

A computer or a virtual machine that is always on, with a 64-bit processor: Intel, AMD or ARM, a Raspberry
Pi 4 or 5 too.

## Install

**1. Docker.** If the command `docker compose version` prints a version, go on. Otherwise install it (if
there is no `curl`: `sudo apt install curl`):

```sh
curl -fsSL https://get.docker.com | sudo sh
```

**2. bubbles.** Copy these lines into the terminal:

```sh
mkdir bubbles && cd bubbles
curl -fsSLO https://raw.githubusercontent.com/rdh0800/bubbles-install/main/compose.yaml
curl -fsSLO https://raw.githubusercontent.com/rdh0800/bubbles-install/main/deploy.sh
chmod +x deploy.sh
sudo ./deploy.sh
```

At the end it says `Done`. The app starts by itself after a reboot too.

**3.** Find the address of the computer: the command `hostname -I`, the first number. Open
`http://192.168.1.10:7347` with your number and choose a name and a PIN.

The browser says "Not secure". At home this is fine as long as your router keeps the internet out of your
network. Do not open the port 7347 on the router, and away from home use a VPN.

## Update and go back

```sh
sudo ./deploy.sh          # the latest version
sudo ./deploy.sh 0.4.2    # exactly this one, also an older one
```

The script makes a backup, starts the version and waits until it works. If it does not, it prints how to
go back. The data stays in the folder `data`.
