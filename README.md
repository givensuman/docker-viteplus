![docker-viteplus logo](./assets/logo.png)

# docker-[viteplus](https://viteplus.dev)

## Installation

```bash
docker pull ghcr.io/givensuman/viteplus:latest
```

The image is published for `linux/amd64` and `linux/arm64`, tagged `latest` and with the short commit SHA (`sha-…`).

## Usage

Vite+ describes itself as the unified toolchain for the web: a development environment with Vite, package management, testing, and more, with low-level components written in Rust.

Add a service to `compose.yaml`. The default command, `vp`, exits right away, so give the service a command that keeps running:

```yaml
services:
  viteplus:
    image: ghcr.io/givensuman/viteplus:latest
    command: ["sleep", "infinity"]
    ports:
      - "3000:3000"
    volumes:
      - .:/app
    working_dir: /app
```

Start it with `docker compose up -d`, then run `vp` commands in it:

```bash
docker compose exec viteplus vp install # Install dependencies
docker compose exec viteplus vp dev     # Start development server
docker compose exec viteplus vp build   # Build for production
docker compose exec viteplus vp test    # Run tests
docker compose exec viteplus vp lint    # Lint code
docker compose exec viteplus vp format  # Format code
```

## Configuration

To reach the dev server from outside the container, add this to `vite.config.js`:

```javascript
// vite.config.js
export default {
  server: {
    host: '0.0.0.0',
    port: 3000,
    strictPort: true
  }
}
```

To build an image with a particular Vite+ release, pass `--build-arg VP_VERSION=x.y.z`.

## Requirements

Requires [Docker](https://www.docker.com/) or [Podman](https://podman.io/).

## Acknowledgement

This was a clone of [somehow-digital/docker-viteplus](https://github.com/somehow-digital/docker-viteplus) on an Alpine base, with room for tweaking.

## License

[MIT](./LICENSE)
