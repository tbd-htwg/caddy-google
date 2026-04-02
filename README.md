# caddy-hetzner

Custom [Caddy](https://caddyserver.com/) image with the [Hetzner DNS](https://github.com/caddy-dns/hetzner) module for ACME DNS-01 challenges.

## Image

Pushes to GitHub Container Registry when you push a Git tag (for example `v1.0.0`). The image is tagged with that tag, `latest`, and the commit SHA (for example `ghcr.io/tbd-htwg/caddy-hetzner:v1.0.0`).

## Deploy

Copy `docker-compose.yml`, a `./Caddyfile`, `./static` (site root), and `./logs` (empty folder is fine; Caddy writes `access.log` there). Start from [`Caddyfile.example`](Caddyfile.example) if you need a template. Copy [`.env.example`](.env.example) to `.env` and set `HETZNER_API_TOKEN` (and optionally `CADDY_DOMAIN`). Docker Compose loads `.env` next to the compose file for `${VAR}` substitution. Adjust the image name in `docker-compose.yml` if the registry path differs, then:

```bash
docker compose pull && docker compose up -d
```

### Private image: log in with a token

Private packages need authentication before `pull`. Create a [Personal Access Token](https://github.com/settings/tokens) with **`read:packages`** (and **`read:org`** if the package is under an org with SSO, which may also require authorizing the token for that org). Then:

```bash
echo YOUR_TOKEN | docker login ghcr.io -u YOUR_GITHUB_USERNAME --password-stdin
```

Use your GitHub username for `-u` and the token as the password. After login, run `docker compose pull` as above. Public images usually pull without login.

## Local build

```bash
docker build -t caddy-hetzner:local .
```
