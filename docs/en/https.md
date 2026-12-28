# HTTPS and the icon on your phone

[Back](../../README.md) · **English** · [Українська](../uk/https.md)

At home everything works without HTTPS. It is needed for one thing: to install bubbles on a phone, with an
icon and without an address bar. You need a domain name and a certificate for it.

## With the reverse proxy of DSM

1. **Control Panel** → **Security** → **Certificate**: add a certificate for your name.
2. **Control Panel** → **Login Portal** → **Advanced** → **Reverse Proxy** → **Create**:
   - source: **HTTPS**, your name, port `443`;
   - destination: **HTTP**, `localhost`, port `7347`.

Nothing has to be changed in bubbles: it believes a proxy on the same computer. If the page says E1009,
the proxy does not tell who comes. Open the tab **Custom Header** of the same rule and add
`X-Forwarded-For` with the value `$proxy_add_x_forwarded_for` and `X-Forwarded-Proto` with the value
`$scheme`.

## With nginx on another computer

1. Take [nginx.conf](../../nginx.conf) and change the three things named at its beginning.
2. Tell bubbles the address of that computer, see [Settings](settings.md):

```yaml
    environment:
      BUBBLES_PROXY: 192.168.1.5
```

## The icon

Open bubbles by the new address, then **Settings** → **Install on phone**: the steps for your device are
there.

## Do not let the internet in

The name may lead to your home network only. Away from home use a VPN. If somebody from outside gets to
the app through the proxy, it answers E1008 and shows nothing.
