# CoreBit — Home Assistant add-on (Hobby / Homelab)

A **separate, opt-in** distribution of CoreBit packaged as a Home Assistant OS add-on, so
homelab users can try the full network-monitoring platform with a one-click install.

**This track is deliberately isolated from the professional product.** It does not modify
the CoreBit application, its Docker image, its release scripts, or anything an existing
install depends on. The add-on image is simply a *published* CoreBit image with a bundled
PostgreSQL layered on top, published on demand.

## Layout

```
hass-addon/
├── repository.yaml          # HA add-on repository metadata
├── build-and-publish.sh     # Builds + pushes per-arch add-on images to ghcr (on demand)
└── corebit/
    ├── config.yaml          # Add-on manifest (amd64+aarch64, host_network, port, options)
    ├── Dockerfile           # FROM the published CoreBit image + bundled PostgreSQL
    ├── run.sh               # Boots the bundled DB, then hands off to CoreBit's entrypoint
    ├── DOCS.md              # User-facing docs (shown in the add-on's Documentation tab)
    └── CHANGELOG.md
```

## Publishing (maintainer)

```bash
# Pin which released CoreBit image to wrap, and the add-on version to publish:
hass-addon/build-and-publish.sh --corebit-version 1.0.0-b825 --addon-version 1.0.0
```

Requires `docker buildx` and `GHCR_PAT` (read from repo-root `.env`). Pushes
`ghcr.io/cis2131/corebit-haos-amd64` and `-aarch64`, which the HA Supervisor pulls.

Then point users at an add-on **repository** (a small public git repo containing
`repository.yaml` + the `corebit/` folder — this directory is that content). They add its URL
in **HA → Add-on Store → ⋮ → Repositories** and install **CoreBit**.

## Status

- v1: installs, self-contained DB, accessed via exposed port (serves at root — no app change).
- Next: sidebar **Ingress panel**, which needs a backward-compatible base-path change in the
  shared client (a no-op for every non-HA install). Not yet shipped.
- Icons: add `corebit/icon.png` (128×128) and `corebit/logo.png` for the store listing.
