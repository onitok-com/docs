# Onitok CLI (`onitok`)

Bezależnościowy operator CLI w Pythonie 3.11+ (`onitok-cli` v0.1.0, [github.com/onitok-com/cli](https://github.com/onitok-com/cli)), instalowany także automatycznie przez paczkę `onitok-infra_0.2.1_all.deb` jako `/usr/local/bin/onitok`.

## Główne komendy

- **`onitok init`**
  ```bash
  onitok init --dir <katalog> --domain <domena> --tenant <slug> [--port 443|8443] \
    [--smtp-host <host>] [--smtp-port 587] [--smtp-encryption starttls]
  ```
  Tworzy plik `.env` (`chmod 0600`) z losowym `MCP_API_TOKEN`. Odrzuca domeny `.local` (RFC 6762 mDNS).

- **`onitok doctor`**
  ```bash
  onitok doctor --dir <katalog> [--json]
  ```
  Weryfikuje obecność Dockera, plików konfiguracyjnych, uprawnień `.env` i siłę tokenu.

- **`onitok hostguard check`**
  ```bash
  onitok hostguard check --dir <katalog>
  ```
  Weryfikuje zgodność polityki `wellmanifest.hostguard/policy/v1` (`onitok-local-box.hostguard.json`), limity zasobów `low-ram-v1` w `compose.yml` oraz bieżące obciążenie hosta (CPU/RAM/swap/pressure/dysk/fd/inode/zombie).

- **`onitok tenant`**
  ```bash
  onitok tenant list
  onitok tenant add --slug <slug> --name <nazwa> --scope scope://onitok/<slug>/default
  ```
  Zarządza organizacjami z walidacją gramatyki `scope://<domain>/<organization>/<project>[/<workspace>[/<user>]]`.

- **`onitok cert export`**
  ```bash
  onitok cert export --out ./ca-export
  ```
  Eksportuje certyfikat Root CA z Caddy oraz gotowe skrypty instalacyjne dla 5 systemów operacyjnych (Windows GPO, macOS, Linux, iOS, Android).

- **`onitok discover`**
  ```bash
  onitok discover [--probe-http] [--notify-tellmesh] [--dry-run] [--json]
  ```
  Skanuje lokalne urządzenia LAN na podstawie `/proc/net/arp` (oraz opcjonalnie `avahi-browse`). Z flagą `--probe-http` rozpoznaje panele parowania Onitok/HeyESP wyłącznie po prywatnych adresach IPv4 i bez podążania za przekierowaniami HTTP. Z flagą `--notify-tellmesh` wysyła powiadomienie Web Push przez `https://tellmesh.com/gw/v1/notify` (`TELLMESH_NOTIFY_TOKEN=hsc_…`) wyłącznie dla nowo wykrytych hostów; stan zapisywany jest z uprawnieniami `0600` w `~/.config/onitok/seen-devices.json`.

- **`onitok line`**
  ```bash
  onitok line '<op>: <obiekt> <json>'
  ```
  Wykonuje polecenia w formacie `data-plane.line/v1` (`wellmanifest/data-gateway`), odrzucając nieznane operacje kodem `GW-UNSUPPORTED-001` (fail-closed).

- **`onitok --version`** — wyświetla zainstalowaną wersję CLI.
