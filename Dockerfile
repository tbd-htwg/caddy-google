FROM docker.io/caddy:builder AS builder
RUN xcaddy build \
    --with github.com/caddy-dns/hetzner@v2.0.0-preview-3
FROM docker.io/caddy:latest
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
