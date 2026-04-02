# caddy-hetzner

Custom [Caddy](https://caddyserver.com/) image with the [Hetzner DNS](https://github.com/caddy-dns/hetzner) module for ACME DNS-01 challenges.

## Image

Pushes to GitHub Container Registry on every push to `main` (and via **Actions → Docker publish → Run workflow**):

`ghcr.io/tbd-htwg/caddy-hetzner:latest` (also tagged with the commit SHA).

## Deploy

Copy `compose.yaml`, a `./Caddyfile`, `./static` (site root), and `./logs` (empty folder is fine; Caddy writes `access.log` there). Start from [`Caddyfile.example`](Caddyfile.example) if you need a template. Set `CADDY_DOMAIN` and `HETZNER_API_TOKEN` (e.g. in a `.env` file next to compose; see `compose.yaml`). Adjust the image name in `compose.yaml` if the registry path differs, then:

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
