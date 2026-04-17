# caddy-google 

Custom [Caddy](https://caddyserver.com/) image with the [Google Cloud DNS](https://github.com/caddy-dns/googleclouddns) module for ACME DNS-01 challenges.

## Image

Pushes to GitHub Container Registry when you push a Git tag (for example `v1.0.0`). The image is tagged with that tag, `latest`, and the commit SHA (for example `ghcr.io/tbd-htwg/caddy-google:v1.0.0`).

## Google Cloud DNS

1. Create a **managed zone** in [Cloud DNS](https://console.cloud.google.com/networking/dns) for your domain (nameservers must point to Google for public zones).
2. Create a **service account** with the **DNS Administrator** role (or a custom role that allows creating/updating `_acme-challenge` TXT records in that zone). Download a JSON key if you use file-based auth.
3. Set **`GCP_PROJECT`** to the project ID that owns the DNS zone.

Authentication follows the [Google Cloud Go client libraries](https://github.com/googleapis/google-cloud-go#authorization): set **`GOOGLE_APPLICATION_CREDENTIALS`** to the path of the service account JSON inside the container (mount the file and set that path), or use **`gcp_application_default`** in the Caddyfile with the same path. See [libdns/googleclouddns](https://github.com/libdns/googleclouddns#authenticating) for details.

## Deploy

Copy `docker-compose.yml`, a `./Caddyfile`, `./static` (site root), and `./logs` (empty folder is fine; Caddy writes `access.log` there). Start from [`Caddyfile.example`](Caddyfile.example) if you need a template. Copy [`.env.example`](.env.example) to `.env` and set `GCP_PROJECT`, `CADDY_DOMAIN`, and credentials (for example `GOOGLE_APPLICATION_CREDENTIALS` after mounting a key file—see comments in `.env.example`). Docker Compose loads `.env` next to the compose file for `${VAR}` substitution. Adjust the image name in `docker-compose.yml` if the registry path differs, then:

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
docker build -t caddy-google:local .
```
