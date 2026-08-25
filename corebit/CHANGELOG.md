# Changelog

## 1.0.1
- Fix bundled PostgreSQL failing to start on boot ("could not create lock file
  /run/postgresql/..."): the socket directory on tmpfs is now created and owned by
  the postgres user before start.

## 1.0.0
- Initial Home Assistant add-on for CoreBit (Hobby / Homelab track).
- Self-contained: bundles PostgreSQL under `/data` (no external database add-on needed).
- amd64 + aarch64. Accessed via the exposed port; CoreBit keeps its own login.
