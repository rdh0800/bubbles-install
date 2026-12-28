# Install on QNAP

[Back](../../README.md) · **English** · [Українська](../uk/qnap.md)

You need Container Station 3. Nobody has tried these steps on a real QNAP yet: if something differs, tell
us.

1. Open **App Center** and install **Container Station**.
2. Open **Container Station** → **Applications** → **Create**. Name: `bubbles`.
3. Copy the text from step 3 of the [README](../../README.md) into the field.
4. Press **Validate**, then **Create**.
5. Open the address of your QNAP with `http://` and `:7347` at the end, like `http://192.168.1.10:7347`,
   and choose a name and a PIN.

Do not open the port 7347 on the router, and away from home use a VPN.

**Update:** make a backup in the app first (**Settings** → **Backups**). Then stop the application and
create it again with the same name and text: it downloads the new version.
