# Memos for Cloud in a Bottle

[Memos](https://github.com/usememos/memos) is a self-hosted note-taking app: short notes with tags, in a timeline. This repo packages it to run on your own Bottle.

## Deploy

Fork this repo, then run:

```
bottle app deploy https://github.com/<your-username>/memos-bottle --wait
```

Memos is at `memos.<your-bottle-domain>` and only you can reach it, after signing in to your Bottle.

## First visit

Memos has its own accounts. On your first visit, after the Bottle login, Memos asks you to create an account. That first account is the admin.

## Data

Everything Memos stores is in the app's data directory on your Bottle, `app_data/memos/` (`/data/app_data/memos` inside the container): the SQLite database `memos_prod.db` and uploaded files under `assets/`. Updating or reloading the app keeps it.

## Upgrading Memos

Change the tag and digest on the `FROM` line in the `Dockerfile`, push, and reload the app.

## Credit

Memos is made by the [usememos](https://github.com/usememos) team and released under the [MIT License](https://github.com/usememos/memos/blob/main/LICENSE). This repo only adds the Bottle packaging, also MIT.
