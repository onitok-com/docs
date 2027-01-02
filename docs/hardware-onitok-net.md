# Sprzęt, aplikacje i ekosystem `onitok.net`

Domena **`onitok.net`** grupuje fizyczne urządzenia sieciowe, firmware, instalator przeglądarkowy, aplikacje lokalne/mobilne, warstwę WebRTC/OPFS oraz pipeline wydawniczy (Workspace 0.6.0 / 0.6.1, przestrzeń `scope://onitok.net/onitok-com/*`).

## Węzły sprzętowe (`onitok.net` → zamówienia w `user.onitok.com`)

| Węzeł / Witryna | Platforma | Cena netto | Link zamówienia |
| --- | --- | --- | --- |
| **[nano.onitok.net](https://nano.onitok.net/)** | Onitok NANO (ESP32) | **300 PLN** | `https://user.onitok.com/?plan=hardware-only&device=nano-onitok-net` |
| **[pi.onitok.net](https://pi.onitok.net/)** | Onitok PI (Raspberry Pi) | **900 PLN** | `https://user.onitok.com/?plan=hardware-only&device=pi-onitok-net` |
| **[orin.onitok.net](https://orin.onitok.net/)** | Onitok ORIN (Jetson Orin, Edge AI) | **2 900 PLN** | `https://user.onitok.com/?plan=hardware-only&device=orin-onitok-net` |

Każde repozytorium węzła (`nano-onitok-net`, `pi-onitok-net`, `orin-onitok-net`) zawiera zdjęcia produktowe, moduły panelu zgodne z `oqlos/dsllm` oraz skrypt publikacji `deploy/publish-plesk.sh`. Wysyłka: PL 0 PLN, UE 49 PLN.

## Firmware i platformy wbudowane

- **`esp32-p4`** (Onitok NANO 0.6.0) — wariant laboratoryjny dla **Waveshare ESP32-P4-NANO-KIT-A 29027** (16 MB flash, PSRAM, PHY IP101, opcjonalna kamera MIPI CSI OV5647, ekran SPI). Zawiera serwisowy obraz koprocesora **C6 2.12.13**, skrypty doboru rewizji (`choose.py`), kompilację (`compile.sh`) oraz dokumentację USB, OTA i testów. Przejście z 0.5.0 wymaga pełnej instalacji USB.
- **`esphome`** — profile **ESPHome 2026.12.2** dla płytek GEEK, P4 i Wi-Fi (`lan-early`, `lan-3`, `wifi-early`, `wifi-3`; bez kamery). Budowanie: `python3 hardware/build.py geek <katalog>` i `esphome compile`.
- **`pi`** — generator planów usług i plików `compose.yaml` dla Raspberry Pi (`python3 pi/box.py --help`). Skrypt `install.sh` uruchamia tryb `--apply` i wymaga świadomego wskazania urządzenia docelowego.

## Aplikacje webowe, lokalne, mobilne i brzegowe

- **`onitok-net` ([onitok.net](https://onitok.net/))** — panel i konfigurator **PageVM**, **SVGDoc** oraz **DSLLM** (ścieżka `/demo/`). Zasoby **WASM** i wagi **ONNX** kopiowane są z `build` przez `release/stage.py onitok.net`.
- **`get-onitok-net` ([get.onitok.net](https://get.onitok.net/))** — instalator przeglądarkowy Onitok NANO **0.6.1** (zgodny z OnMyKey), w tym punkty `/p4/` i `/biuro/`. Lokalnie uruchamiany przez `python3 release/usb_site.py` (Python 3.11+) lub `release/usb.cmd` na Windows.
- **`docs-onitok-net` ([docs.onitok.net](https://docs.onitok.net/))** — przewodnik offline w pojedynczym pliku HTML, który służy także jako dokumentacja wbudowana w firmware urządzeń (generowanie przez `python3 release/guide.py`).
- **`nas-onitok-net` (`nas.onitok.net`)** — przeglądarkowy skrót do lokalnej usługi pod osobnym originem HTTPS (wymaga sparowania w tym samym profilu, bez zmian DNS).
- **`web-mesh` (`https://onitok.net/mesh/`)** — wymiana danych **WebRTC** i **OPFS** dla dwóch odseparowanych originów (`get` i `onitok.net`); eksport metadanych `resource.json` dla lokalnego testu HI.
- **`host`** — aplikacja w **Go** dla Linux, Windows i macOS (`bash build.sh`, wynik w `build/apps/`, tryb demo: `go run . -demo`). Zawiera osobny proces Python **Onitok Biuro** (`office/`, w tym `ksef-test`) do lokalnego porównywania dokumentów.
- **`android`** — aplikacja Android 9+ (0.3.0) jako tymczasowy serwer Wi-Fi; wymaga Android SDK 35, ECJ 3.39.0, ZXing 3.5.3 oraz własnego keystore (`build.sh`).
- **`ios`** — projekt źródłowy XcodeGen + Swift (`OnitokGuide.swift`, `project.yml`) bez gotowego pliku IPA; na iPhone rekomendowane jest otwarcie `get.onitok.net` jako PWA.
- **`oqllm-edge`** — lekki router krótkich podpowiedzi dla mikrokontrolera (`edge/router.py`); domyślnie działa lokalnie, opcja `--remote` wysyła nieznane pytania do API OQLLM. Test: `python3 tests/edge.py tests/oqllm-openapi.json`.
- **`tellmesh-bridge`** — lokalna symulacja katalogu węzłów HI (`python3 pilot.py resource.json`) na bazie metadanych z `web-mesh` (tymczasowa baza lokalna, nie produkcyjna integracja).
- **`digitname-import`** — statyczny podgląd wybranego kontaktu wdrażany pod `https://digitname.com/onitok-import/` (nie zapisuje zdalnie rekordów).

## Pipeline składania i wydań (`build` + `release`)

- **`build`** — jedno źródło artefaktów wydawniczych:
  - `apps/` — 6 archiwów aplikacji hosta i APK (0.3.0),
  - `firmware/` — 2 pełne obrazy P4 0.6.0, pełny obraz serwisowy C6 2.12.13 oraz osobna aplikacja do osadzenia w P4,
  - `office/` — przenośna próbka obiegu dokumentów,
  - `web/` — zasoby WASM i wagi modelu ONNX,
  - `plesk/` — gotowa paczka wdrożeniowa `get-onitok-net-0.6.1-plesk.zip`.
- **`release`** — skrypty orkiestrujące i weryfikujące (`stage.py`, `catalog.py`, `guide.py`, `smoke.py`, `check.py`, `check.mjs`, `init_repos.py`, `repos.json`), dokumentacja planów zmian (`roadmap/`: 27 kart, `ROADMAP.md`, `TODO.md`) oraz katalog usług `.wellmanifest/service-catalog.json`.
