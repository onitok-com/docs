# Ekosystem i repozytoria `@onitok-com`

W skład ekosystemu **onitok-com** wchodzi **29 repozytoriów i modułów** zorganizowanych w cztery grupy: portale publiczne i organizację, rdzeń On-Premise z narzędziami operatora, witryny i węzły webowe `onitok.net` oraz warstwę sprzętu, firmware, aplikacji klienckich i pipeline'u wydawniczego.

## Grupa A — Portale publiczne i organizacja (6)

Wszystkie repozytoria w tej grupie są publiczne na GitHubie (`github.com/onitok-com/*`).

| Repozytorium | Widoczność / Scope | Rola i artefakty | Endpoint / Punkt wejścia | Technologia |
| --- | --- | --- | --- | --- |
| `onitok-com/onitok-com` | Publiczne (`scope://onitok.com/onitok-com/site`) | Publiczna oferta B2B, dynamiczny silnik `dsllm.onitok-page/2`, panel admina NL → DSL (`OnitokOqllm`), strony prawne `/legal/*`, katalog `ssot/product-catalog.json` | [onitok.com](https://onitok.com/), [admin.onitok.com](https://admin.onitok.com/) | PHP 8.3, JSON SSOT, Plesk |
| `onitok-com/user` | Publiczne (`onitok.user`) | Panel klienta: PersonAuth OIDC+PKCE (`user-onitok-com`), lookup NIP, kalkulator VAT B2B, zamówienia, protokół z `pay.onitok.com`, poświadczenia `onitok.entitlement/v1` | [user.onitok.com](https://user.onitok.com/) | PHP 8.3, SQLite, Plesk |
| `onitok-com/pay` | Publiczne (`onitok.pay`) | Niezależny portal płatności (`pay-onitok-com`), bramka auth-only (`HTTP 401`), protokół merchant HMAC-SHA256, B2B Proforma, Sandbox, adaptery Stripe / P24 / PayU / Tpay | [pay.onitok.com](https://pay.onitok.com/) | PHP 8.3, SQLite, Plesk |
| `onitok-com/get` | Publiczne (`onitok.get`) | Portal dystrybucji paczek `.deb` (`onitok-infra`) wyłącznie po zalogowaniu PersonAuth (`get-onitok-com`), 15-min tokeny Bearer CLI, audyt pobrań | [get.onitok.com](https://get.onitok.com/) | PHP 8.3, SQLite, Plesk |
| `onitok-com/docs` | Publiczne (`onitok-com.docs`) | Dokumentacja architektury, zależności, wdrożenia i operacji całego ekosystemu + `llms.txt` | [docs.onitok.com](https://docs.onitok.com/) | MkDocs 1.6.1 Material, Python, Plesk |
| `onitok-com/.github` | Publiczne (`onitok-com.org`) | Profil organizacji GitHub i bazowa mapa SSOT (`ssot/org.ssot.json`) | [github.com/onitok-com](https://github.com/onitok-com) | Markdown, JSON SSOT |

## Grupa B — Rdzeń On-Premise i narzędzia (4)

| Repozytorium | Widoczność / Scope | Rola i artefakty | Endpoint / Punkt wejścia | Technologia |
| --- | --- | --- | --- | --- |
| `onitok-com/local-box` | Prywatne (`onitok-com.local-box`) | Czysty produkcyjny stos Docker Compose (Caddy, PersonAuth, Lockerless, SubAuth, HostGuard `low-ram-v1`), pakowanie `.deb` **`onitok-infra_0.2.1_all.deb`** | `compose.yml`, `dist/releases.json` | Docker Compose v2, Caddy 2, PHP, Systemd, Debian pkg |
| `onitok-com/cli` | Publiczne (`onitok-com.cli`) | Bezależnościowy operator CLI (`onitok` v0.1.0): `init`, `doctor`, `hostguard check`, `tenant`, `cert export`, `discover`, `line` | `/usr/local/bin/onitok` (`pyproject.toml`) | Python 3.11+ (stdlib) |
| `onitok-com/net-twin` | Prywatne (`onitok-com.net-twin`) | Cyfrowy bliźniak sieci firmowej: overlay `compose.twin.yml` na `local-box/compose.yml` (CoreDNS dual-stack `172.28.0.53`, Mailpit, `client-lan`), testy E2E 18/18 (`443` i `8443`) oraz `test-discover` | `compose.twin.yml`, `Makefile` | Docker Compose v2, CoreDNS, Mailpit, Python |
| `onitok-com/profile-bridge` | Prywatne (`0.8.0-dev`) | Współdzielone UI szyfrowanych profili i jawny lokalny adapter do `onitok` CLI / `local-box` (bez zdalnej publikacji i bez nadpisywania istniejącego `.env`) | `http://localhost:8081/profiles.html`, `bin/onitok-profile.mjs` | Node.js 22+, Python 3 |

## Grupa C — Witryny i węzły webowe `onitok.net` (9)

| Repozytorium / Moduł | Widoczność / Scope | Rola i artefakty | Endpoint / Punkt wejścia | Technologia |
| --- | --- | --- | --- | --- |
| `onitok-com/onitok-net` | Prywatne (`scope://onitok.net/onitok-com/onitok-net`) | Panel i konfigurator PageVM, SVGDoc oraz DSLLM (zasoby WASM i wagi ONNX składane z `build` przez `release/stage.py`) | [onitok.net](https://onitok.net/) (`/demo/`) | HTML/JS, WASM, ONNX, DSLLM |
| `onitok-com/web-mesh` | Prywatne (`scope://onitok.net/onitok-com/web-mesh`) | Warstwa WebRTC i OPFS współdzielona między originami (`get` i `onitok.net`), eksport metadanych `resource.json` dla testu HI | `https://onitok.net/mesh/` | WebRTC, OPFS, JavaScript |
| `onitok-com/nano-onitok-net` | Prywatne | Strona produktowa i węzeł sprzętowy **Onitok NANO** (ESP32, 300 PLN netto), moduły panelu `oqlos/dsllm` i zdjęcia produktowe | [nano.onitok.net](https://nano.onitok.net/) | Statyczny HTML/CSS/JS, Plesk |
| `onitok-com/pi-onitok-net` | Prywatne | Strona produktowa i węzeł sprzętowy **Onitok PI** (Raspberry Pi, 900 PLN netto), moduły panelu `oqlos/dsllm` i zdjęcia produktowe | [pi.onitok.net](https://pi.onitok.net/) | Statyczny HTML/CSS/JS, Plesk |
| `onitok-com/orin-onitok-net` | Prywatne | Strona produktowa i węzeł sprzętowy **Onitok ORIN** (Jetson Orin, 2 900 PLN netto), moduły panelu `oqlos/dsllm` i zdjęcia produktowe | [orin.onitok.net](https://orin.onitok.net/) | Statyczny HTML/CSS/JS, Plesk |
| `get-onitok-net` | Lokalny workspace `0.6.1` (`scope://onitok.net/onitok-com/get-onitok-net`) | Instalator przeglądarkowy Onitok NANO 0.6.1 (współpraca z OnMyKey), tryb lokalny `usb_site.py` / `usb.cmd` oraz paczka Plesk | [get.onitok.net](https://get.onitok.net/) (`/p4/`, `/biuro/`) | WebUSB/WebSerial, Python 3.11+ |
| `docs-onitok-net` | Lokalny workspace (`scope://onitok.net/onitok-com/docs-onitok-net`) | Przewodnik offline w pojedynczym pliku HTML osadzany również w firmware urządzeń (generowany przez `release/guide.py`) | [docs.onitok.net](https://docs.onitok.net/) | HTML/CSS (single-file) |
| `nas-onitok-net` | Lokalny workspace (`scope://onitok.net/onitok-com/nas-onitok-net`) | Przeglądarkowy skrót do lokalnej usługi NAS pod osobnym originem HTTPS (wymaga sparowania w tym samym profilu) | `https://nas.onitok.net/` | HTML/JS |
| `digitname-import` | Lokalny workspace (`scope://onitok.net/onitok-com/digitname-import`) | Moduł podglądu wybranego kontaktu (bez zdalnego zapisu rekordu), wgrywany jako podfolder `onitok-import` | `https://digitname.com/onitok-import/` | HTML/JS |

## Grupa D — Firmware, aplikacje natywne, brzeg AI i pipeline wydawniczy (10)

Moduły utrzymywane w lokalnym workspace `onitok-com` (`scope://onitok.net/onitok-com/*`, import Workspace 0.6.0 / 0.6.1).

| Moduł | Scope | Rola i artefakty | Punkt wejścia / Service ref | Technologia |
| --- | --- | --- | --- | --- |
| `esp32-p4` | `scope://onitok.net/onitok-com/esp32-p4` | Firmware **Onitok NANO 0.6.0** dla Waveshare ESP32-P4-NANO-KIT-A 29027 (16 MB flash, PSRAM, IP101, opcjonalna kamera OV5647, serwis C6 2.12.13, USB/OTA) | `proc://onitok/nano`, `compile.sh`, `choose.py` | ESP-IDF, CMake, C, Python |
| `esphome` | `scope://onitok.net/onitok-com/esphome` | Profile ESPHome 2026.12.2 dla płytek GEEK, P4 i Wi-Fi (`lan-early`, `lan-3`, `wifi-early`, `wifi-3`) | `proc://onitok/esphome`, `hardware/build.py` | ESPHome 2026.12.2, YAML, Python |
| `pi` | `scope://onitok.net/onitok-com/pi` | Generator planów usług i `compose.yaml` dla Raspberry Pi (`--apply` w `install.sh`) | `proc://onitok/pi`, `pi/box.py` | Python, Docker Compose |
| `host` | `scope://onitok.net/onitok-com/host` | Aplikacja hosta dla Linux, Windows i macOS oraz oddzielny proces Python **Onitok Biuro** (w tym `ksef-test`) | `proc://onitok/host`, `proc://onitok/office`, `go.mod` | Go, Python |
| `android` | `scope://onitok.net/onitok-com/android` | Aplikacja Android 9+ (wersja 0.3.0) jako tymczasowy serwer Wi-Fi | `proc://onitok/android`, `build.sh` | Android SDK 35, ECJ 3.39.0, ZXing 3.5.3 |
| `ios` | `scope://onitok.net/onitok-com/ios` | Projekt źródłowy iOS z serwerem instrukcji (`OnitokGuide.swift`, bez gotowego IPA; alternatywnie PWA z `get`) | `proc://onitok/ios`, `project.yml` | XcodeGen, Swift/Xcode |
| `oqllm-edge` | `scope://onitok.net/onitok-com/oqllm-edge` | Lekki router krótkich podpowiedzi dla mikrokontrolera (domyślnie lokalny; opcjonalnie `--remote` do API OQLLM) | `proc://onitok/decide`, `edge/router.py` | Python, C, JSON Schema |
| `tellmesh-bridge` | `scope://onitok.net/onitok-com/tellmesh-bridge` | Lokalna symulacja katalogu węzłów HI dla metadanych `resource.json` z `web-mesh` (tymczasowa baza lokalna) | `proc://onitok/resource`, `pilot.py` | Python |
| `build` | `scope://onitok.net/onitok-com/build` | Centralne źródło binariów i artefaktów: archiwa aplikacji/APK 0.3.0, obrazy P4 0.6.0 i C6 2.12.13, `office/`, WASM/ONNX oraz `plesk/get-onitok-net-0.6.1-plesk.zip` | `proc://onitok/artifacts` | Artefakty binarne, ZIP |
| `release` | `scope://onitok.net/onitok-com/release` | Pipeline składania, walidacji i planowania wydań (`stage.py`, `catalog.py`, `guide.py`, `smoke.py`, `check.py`, `check.mjs`, `roadmap/` — 27 kart) | `proc://onitok/release`, `repos.json` | Python, Node.js |

## Powiązanie z dokumentacją portali i sprzętu

- Szczegóły zależności między modułami: [Architektura i zależności](dependencies.md)
- Architektura portali `*.onitok.com` i oferty: [Portale `onitok.com` i oferta](portals-commerce.md)
- Szczegóły urządzeń i pipeline'u `onitok.net`: [Sprzęt i ekosystem `onitok.net`](hardware-onitok-net.md)
