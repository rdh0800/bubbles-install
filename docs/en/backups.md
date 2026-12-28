# Backups and moving to another server

[Back](../../README.md) · **English** · [Українська](../uk/backups.md)

The app makes a backup of everything every night at 3:30 and keeps it for 30 days. The list is in the app:
**Settings** → **Backups**. There you can make one now, download, restore, or upload a file.

- The files are in the folder of the project: `docker/bubbles/data/backups`. **If the disk dies, they die
  with it.** Download one now and then, or let Hyper Backup copy the folder `docker/bubbles`.
- A downloaded file is not encrypted. Keep it like a personal document.
- With two participants the other one confirms a restore. What was there before becomes a backup too, so a
  restore can be undone.

## Moving

1. Download a backup from the old server.
2. Install bubbles in the new place.
3. On its first screen choose **Restore from a backup** and pick the file.
4. Sign in with your old PIN.
