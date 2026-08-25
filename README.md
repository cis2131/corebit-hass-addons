<p align="center">
  <img src="corebit/logo.png" alt="CoreBit" height="96">
</p>

<h1 align="center">CoreBit — Home Assistant Add-on</h1>

<p align="center">
  Map and monitor your whole network from inside Home Assistant.<br>
  MikroTik · SNMP · Prometheus / node_exporter · Proxmox · HP iLO · VMware · ICMP & service probes.
</p>

<p align="center">
  <a href="https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Fcis2131%2Fcorebit-hass-addons">
    <img src="https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg" alt="Add repository to your Home Assistant">
  </a>
</p>

---

**CoreBit** is a professional network monitoring and topology platform — an interactive map of
your infrastructure with live device status, traffic, alarms, and reporting. This add-on packages
it for Home Assistant OS so home-lab users can run the full app with **one click** and **no
separate database to set up** — everything is bundled.

> 💡 This is the same CoreBit application as the standalone product, packaged for Home Assistant.
> It keeps its **own login** and runs entirely on your hardware.

## ✨ What you get

- Interactive, drag-and-drop **network maps** with live status (green/yellow/red).
- **Monitoring** of MikroTik, SNMP, Prometheus/node_exporter, Proxmox VE, HP iLO and VMware.
- **Service probes** — ICMP, TCP, DNS, **DNSSEC**, SSL-certificate expiry, HTTP(S), UDP.
- **Traffic / bandwidth** graphs, metric & vitals **alarms**, and notifications.
- IPAM, VLAN discovery, MAC-address tables, rack elevations, backups — and more.
- **Self-contained**: a PostgreSQL database is bundled inside the add-on. Nothing else to install.

## 🚀 Install

1. Click the **“Add repository”** badge above (or, in Home Assistant, go to
   **Settings → Add-ons → Add-on Store → ⋮ (top-right) → Repositories** and paste:
   `https://github.com/cis2131/corebit-hass-addons`).
2. The **CoreBit** add-on now appears in the store — open it and click **Install**.
   *(First install downloads the image; give it a minute.)*
3. Click **Start**. The first start initializes the bundled database, so allow a few extra seconds.
4. Click **Open Web UI** (or browse to `http://<your-ha-host>:3000`).
5. Log in with:

   | Username | Password |
   |----------|----------|
   | `admin`  | `admin`  |

   **Change this immediately** in **Settings → Users**.

## ⚙️ Configuration

Most configuration happens **inside CoreBit** (add devices, maps, credentials, notifications).
The add-on itself only needs:

- **Port** — the web UI is on **3000** by default. If that port is already used on your host,
  open the add-on’s **Configuration → Network** section, set a free port (e.g. `3010`), and
  restart. The **Open Web UI** button follows whatever you choose.
- **Log level** (optional) — under **Configuration → Options**.

## 💾 Your data & backups

- The bundled PostgreSQL database, secrets and backups live in the add-on’s persistent
  `/data` volume.
- **A Home Assistant snapshot/backup includes your CoreBit data automatically.** You can also
  use CoreBit’s own **Settings → Backup** for a portable CoreBit backup file.
- Updating the add-on keeps your data.

## 📋 Requirements & notes

- **Architectures:** `amd64` (Intel/AMD) and `aarch64` (64-bit ARM, e.g. Raspberry Pi 4/5 on a
  64-bit OS). 32-bit systems are not supported.
- CoreBit polls devices by IP (ICMP/SNMP/APIs) and this works out of the box. Wide **subnet
  scanning** and L2/ARP neighbour discovery can be more limited than a bare-metal install
  because the add-on runs on Home Assistant’s container network.
- A **sidebar panel** (embedded in the HA menu) is planned for a future version; for now use the
  **Open Web UI** button / the port.

## ❓ Troubleshooting

- **Store still shows an old version after an update was published** — in the Add-on Store use
  **⋮ → Reload** to refresh the repository, then update.
- **Won’t start / “address already in use”** — the chosen host port is taken; change it under
  **Configuration → Network** and restart.
- **Check the logs** — the add-on’s **Log** tab shows database startup and CoreBit output.

## 🔗 Links

- Website: <https://corebit.network>
- Add-on repository: <https://github.com/cis2131/corebit-hass-addons>

---

<sub>Home Assistant is a trademark of the Open Home Foundation. This is a community add-on and is
not affiliated with the Home Assistant project.</sub>
