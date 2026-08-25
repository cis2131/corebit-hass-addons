# CoreBit (Home Assistant add-on)

Run **CoreBit** — network topology mapping and monitoring — directly on Home Assistant OS.
This is a self-contained build for hobby / homelab use: it bundles its own database, so
there is nothing else to install.

> This add-on is the same CoreBit application as the professional product, packaged for
> Home Assistant. CoreBit keeps its **own login** (default `admin` / `admin` — change it on
> first login).

## Install

1. In Home Assistant go to **Settings → Add-ons → Add-on Store**.
2. Open the **⋮** menu (top right) → **Repositories**, and add:
   `https://github.com/cis2131/corebit-hass-addons` *(or the repo URL you were given)*.
3. Find **CoreBit** in the store and click **Install**.
4. Click **Start**, then **Open Web UI** (or browse to `http://<your-ha-host>:3000`).
5. Log in with `admin` / `admin` and change the password in **Settings → Users**.

## What it needs

- **Raw network access** — CoreBit probes your LAN (ICMP ping, SNMP,
  MikroTik/Proxmox/iLO APIs), which needs raw-socket capability (`NET_RAW`/`NET_ADMIN`).
  The add-on requests this automatically. Outbound probes reach your LAN via the host.
- **Port** — the web UI is on **3000** by default. If that port is taken on your host,
  change it in the add-on's **Network** section (Configuration → Network), then restart.
  *(Note: because it runs on the container network, wide subnet **scanning** and L2/ARP
  neighbour discovery may be more limited than a bare-metal CoreBit install; polling of
  known devices by IP works normally.)*
- **Storage** — all state lives under the add-on's `/data` volume: the bundled PostgreSQL
  database, generated secrets, and backups. This is persisted across restarts and is
  **included in Home Assistant snapshots**, so an HA backup captures your CoreBit data too.

## Configuration

| Option | Description |
|--------|-------------|
| `log_level` | Verbosity of add-on logs (`info` by default). |

Everything else is configured **inside CoreBit** (devices, maps, credential profiles,
notifications, etc.).

## Data & backups

- The database is bundled and stored at `/data/postgres`; you do **not** need a separate
  PostgreSQL add-on.
- Take a **Home Assistant snapshot** to back up CoreBit, or use CoreBit's own
  **Settings → Backup** for a portable CoreBit backup file.

## Notes / limitations

- Architectures: **amd64** and **aarch64** (64-bit). 32-bit Raspberry Pi is not supported.
- The **sidebar panel (Ingress)** is planned for a later version; for now use the exposed
  port / **Open Web UI** button.
- This add-on tracks a specific released CoreBit version and is published on demand — it is
  independent of the standard CoreBit release channels.
