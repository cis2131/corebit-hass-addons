## 1.1.1

- Updated to CoreBit b843.
- UniFi controller health is now a proper, visible "Controller Health" alarm (names the degraded subsystem) that notifies on your channels; a degraded controller no longer shows a bare warning with no cause.
- UniFi access points/switches/gateways now raise device status notifications like any other device.

## 1.1.0

- Updated to CoreBit b842.
- Fixed: a UniFi controller in a Warning state (e.g. high disk or a degraded health subsystem) now loads and creates its devices — previously it connected and showed vitals but listed no access points/switches.
- Device icon picker previews the device type default icon correctly.

## 1.0.9

- Updated to CoreBit b841.
- UniFi controller: Debug Probe now shows why no devices load (login, real site name, device/client counts), and a wrong site no longer takes the controller offline.

## 1.0.8

- Updated to CoreBit b840 (stable).
- New device icon library: large built-in set, 1500+ searchable icons, and your own uploads (SVGs support light/dark theme colours).
- Device type editor and per-device icons; map background images; per-device Full/Compact/Minimal display size.
- UniFi Network controller support, DNSSEC probe, and stability fixes.
- Now also published for aarch64 (64-bit ARM) in addition to amd64.

# Changelog

## 1.0.7
- Reports install type as "Home Assistant" to the licensing server; in-app updater shows
  the Add-on Store update path. (CoreBit b839)

## 1.0.6
- Complete UniFi integration: controller + placeable devices, full enrichment (vitals,
  interfaces, IPAM, metrics history), controller CPU/mem/disk, rich metrics
  (clients/experience/PoE/radio-util, charted + historised), hybrid API+SNMP custom
  metrics, and automatic topology incl. the CloudKey. AI knows UniFi devices. (CoreBit b838)

## 1.0.5
- Full UniFi Network controller support (CloudKey / UDM / self-hosted): add the controller,
  see every UniFi device inside it, auto-create/match them as placeable devices with
  vitals, interfaces, IPAM, metrics history, automatic topology and live per-link
  bandwidth. Plus DNSSEC probe, per-volume disk gauges, and stability fixes. (CoreBit b837)

## 1.0.4
- Preview beta wrapping CoreBit b833: includes the UniFi controller connectivity test
  (foundation for deeper UniFi support) plus the recent fixes (Attention routing, disk
  gauges, DNSSEC probe, dynamic VM-host connections). amd64-only beta.

## 1.0.3
- Switch from host networking to bridged networking with a remappable port, fixing an
  "address already in use (0.0.0.0:3000)" crash when the host already uses port 3000.
  You can now change the host port in the add-on's Network section. ICMP/SNMP/API
  polling still works (NET_RAW/NET_ADMIN retained).

## 1.0.2
- Fix bundled PostgreSQL bootstrap failing with "password authentication failed for
  user corebit / role does not exist": the role/database are now created as the
  postgres superuser over the local trust socket, and the app's DB credentials are
  only exported after bootstrap. Recovers automatically on an already-initialised
  cluster from a failed 1.0.1 boot.

## 1.0.1
- Fix bundled PostgreSQL failing to start on boot ("could not create lock file
  /run/postgresql/..."): the socket directory on tmpfs is now created and owned by
  the postgres user before start.

## 1.0.0
- Initial Home Assistant add-on for CoreBit (Hobby / Homelab track).
- Self-contained: bundles PostgreSQL under `/data` (no external database add-on needed).
- amd64 + aarch64. Accessed via the exposed port; CoreBit keeps its own login.
