# Architektura i zależności ekosystemu `@onitok-com`

## Schemat przepływów między warstwami

```text
  [Przeglądarka / Klient B2B]                 [Administrator / Operator]
     │  │  │  │                                    │                │
     │  │  │  └─► get.onitok.com (.deb)            │                │
     │  │  └────► pay.onitok.com (HMAC/PSP)        │                │
     │  └───────► user.onitok.com (VAT/orders)     ▼                ▼
     └──────────► onitok.com (DSLLM v2) ◄─── admin.onitok.com   onitok CLI
                       │    ▲                  │        │          │  │
       live-prices.js  │    │ overlay          │ OIDC   │ OQLLM    │  │ discover
       & offers/channel│    │ LiveOffers       │ PKCE   │ + Grant  │  │ (Web Push)
                       ▼    │                  ▼        ▼          │  ▼
              api.prototypowanie.pl     personauth.com  api.oqllm  │ tellmesh.com
              (Stripe/P24/PayU/Tpay)                    .com       │ (/gw/v1/notify)
                                                                   ▼
  [Sieć LAN firmy za routerem]                           onitok-com/local-box
     ├─ Caddy (:443 / :8443) ──► auth.<domena>  (PersonAuth + SMTP OTP)
     ├─                          vault.<domena> (Lockerless scope://)
     ├─                          mcp.<domena>   (SubAuth :8197)
     └─ HostGuard (low-ram-v1)   ▲
                                 │ overlay compose.twin.yml
                        onitok-com/net-twin (CoreDNS + Mailpit + client-lan)

  [Ekosystem sprzętowy i mesh onitok.net]
     nano/pi/orin.onitok.net ──► user.onitok.com/?plan=hardware-only&device=...
     esp32-p4 / esphome / pi / host / android / ios / web-mesh / oqllm-edge
        └─► build ◄── release (stage.py, guide.py, catalog.py) ──► onitok.net, get.onitok.net, docs.onitok.net
```

## Zależności wewnętrzne (`@onitok-com`)

| Źródło (konsument) | Cel (dostawca) | Mechanizm / Kontrakt |
| --- | --- | --- |
| `onitok-com/onitok-com` | `onitok-com/user` | Linki CTA pakietów kierują do `https://user.onitok.com/?plan=one\|multi\|hardware-only` |
| `onitok-com/onitok-com` | `onitok-com/pay` | Deklaracja kanału `pay-onitok-com/channel.json` i link do `https://pay.onitok.com/` |
| `onitok-com/onitok-com` | `nano`/`pi`/`orin-onitok-net` | Linki kart sprzętowych w ofercie `hardware-only` |
| `onitok-com/onitok-com` | `onitok-com/docs` | Link `Dokumentacja` w menu `dsllm.onitok-page/2` → `https://docs.onitok.com/` |
| `onitok-com/user` | `onitok-com/onitok-com` | Synchronizacja oferty na żywo z `versions.json` lub `https://onitok.com/?op=config` |
| `onitok-com/user` | `onitok-com/pay` | Podpisane żądania HMAC-SHA256 (`sessions/create`) oraz odbiór webhooków `api.php?op=pay/webhook` |
| `onitok-com/get` | `onitok-com/local-box` | `deploy/publish-plesk.sh` synchronizuje `local-box/dist/` (`onitok-infra_0.2.1_all.deb`, `releases.json`, `SHA256SUMS`) do `onitok-get-private/releases/` |
| `onitok-com/local-box` | `onitok-com/cli` | Paczka `.deb` instaluje zero-dependency CLI `/usr/local/bin/onitok` |
| `onitok-com/net-twin` | `onitok-com/local-box` | `compose.twin.yml` nakłada warstwę CoreDNS/Mailpit/`client-lan` bezpośrednio na `local-box/compose.yml` |
| `onitok-com/net-twin` | `onitok-com/cli` | Test `make test-discover` weryfikuje `onitok discover` i wysyłkę powiadomień TellMesh |
| `onitok-com/profile-bridge` | `onitok-com/cli`, `onitok-com/local-box` | `bin/onitok-profile.mjs` wywołuje prawdziwe CLI `onitok` do planowania/zastosowania `.env` w docelowym katalogu `local-box` |
| `nano`/`pi`/`orin-onitok-net` | `onitok-com/user` | CTA zakupu urządzenia: `https://user.onitok.com/?plan=hardware-only&device=<slug>` |
| `onitok-net`, `get-onitok-net` | `build`, `release`, `web-mesh` | `release/stage.py` kopiuje artefakty z `build` oraz katalog `/mesh/` z `web-mesh` |
| `esp32-p4` | `docs-onitok-net`, `release`, `build` | `release/guide.py` buduje osadzany przewodnik offline HTML do obrazów firmware |
| `tellmesh-bridge` | `web-mesh` | `pilot.py resource.json` wczytuje metadane wyeksportowane przez `web-mesh` |

## Zależności zewnętrzne (ADOPT, bez duplikacji)

| Komponent / Usługa | Gdzie używany | Rola i protokół |
| --- | --- | --- |
| **`personauth/personauth-com`** ([personauth.com](https://personauth.com)) | `onitok-com` (`admin-onitok-com`), `user` (`user-onitok-com`), `get` (`get-onitok-com`), `pay`, `local-box` | Centralne AuthN: OIDC + PKCE S256, OTP SMTP, Device Grant RFC 8628; w `local-box` budowany z `PERSONAUTH_APP_CONTEXT` |
| **`lockerless/lockerless-com`** | `local-box` | Kustodia sekretów i czasowe dzierżawy `scope://`; kontener budowany z `LOCKERLESS_APP_CONTEXT` |
| **`personauth/subauth`** | `local-box` | Brama autoryzacyjna MCP/OpenWebUI na porcie wewnętrznym `8197` (`MCP_API_TOKEN`); budowana z `SUBAUTH_CONTEXT` |
| **`oqlos/dsllm`** | `onitok-com`, `onitok-net`, `nano`/`pi`/`orin-onitok-net` | Schemat i wzorzec silnika NL → DSL (`dsllm.onitok-page/2`) oraz standaryzowane moduły paneli produktowych |
| **`oqlos/oqllm`** ([api.oqllm.com](https://api.oqllm.com)) | `onitok-com` (`OnitokOqllm.php`), `oqllm-edge` | Opcjonalny adapter LLM (`oqlos/system-one-router`, `/v1/chat/completions`, sonda `/v1/models/`) oraz tryb `--remote` w `oqllm-edge` |
| **`tellmesh.com`** | `onitok-com` (`OnitokOqllm.php`), `cli` (`discover.py`), `net-twin`, `tellmesh-bridge`, `web-mesh` | Granty `tellmesh.grant-receipt/v1` (`X-TellMesh-Grant`) dla `admin.onitok.com` oraz Web Push `POST https://tellmesh.com/gw/v1/notify` (`TELLMESH_NOTIFY_TOKEN=hsc_…`) |
| **`api.prototypowanie.pl`** | `onitok-com`, `pay` | Centralny cennik (`api.php?op=offers/channel&channel=pay-onitok-com`), widget `client/live-prices.js`, geo-routing kanału `pay-onitok-com` oraz bramki PSP (Stripe, Przelewy24, PayU, Tpay) |
| **`subactor.com` & `ifuri-validator-agent[bot]`** | Wszystkie repozytoria z profilem publikacji | Właściciel runtime (`runtimeOwner: subactor`) oraz niezależna walidacja i scalanie PR (`run-local-direct-pr.sh`) |
| **`wellmanifest/*`** | Cały ekosystem | Normatywne standardy SSOT, governance, HostGuard, Plesk, Data Plane, Auth/Authority, Legal/Product/SaaS — zob. [Standardy i bezpieczeństwo](standards.md) |
| **`semcod/portalmenu` & `semcod/portalhub`** | Wszystkie portale webowe (`onitok.com`, `admin`, `user`, `pay`, `get`, `docs`, `onitok.net`, `nano`/`pi`/`orin`) | Wspólny widget `portalmenu@9edbccfa3a311e5256540c6ff184ab5e3ac38edd` pobierający `wellmanifest.portal/menu/v1` z `https://personauth.com/api/v1/portal/menu` oraz lokalny inwentarz `PortalHub` (`GET /api/menu` w sieci LAN) |
| **OnMyKey** | `get-onitok-net` | Zgodność instalatora Onitok NANO 0.6.1 z profilami i sejfem (`upstream/`) |

## Zależności uruchomieniowe i narzędzia budowania

| Warstwa | Wymagania | Komponenty |
| --- | --- | --- |
| **Hosting Plesk (PHP)** | PHP **8.3** (`sqlite3`, `pdo_sqlite`, `curl`, `mbstring`, `json`), nginx, `rsync`, SSH BatchMode | `onitok-com`, `admin.onitok.com`, `user`, `pay`, `get` |
| **Python** | Python **3.10+** (`onitok-infra` `.deb` min_requirements) / **3.11+** (`cli`, `get-onitok-net` `usb_site.py`); **MkDocs 1.6.1** + Material (`docs`) | `cli`, `docs`, `release`, `net-twin`, `oqllm-edge`, `tellmesh-bridge`, `host/office`, `profile-bridge` |
| **Kontenery i sieć** | Docker Engine + Docker Compose v2, `caddy:2-alpine`, CoreDNS, Mailpit, `systemd-oomd` | `local-box`, `net-twin`, `pi` |
| **Node.js** | Node.js **22+** | `profile-bridge` (`bin/onitok-profile.mjs`), `release/check.mjs` |
| **Go** | Go toolchain + `zip` | `host` (`go.mod`) |
| **Embedded / IoT** | ESP-IDF + CMake (`esp32-p4`), **ESPHome 2026.12.2** (`esphome`) | `esp32-p4`, `esphome` |
| **Mobile** | Android SDK 35 + ECJ 3.39.0 + ZXing 3.5.3 (`android`); XcodeGen + Xcode / Swift na macOS (`ios`) | `android`, `ios` |
| **Browser AI / Mesh** | WebAssembly (WASM), ONNX Runtime/wagi modeli, WebRTC, OPFS | `onitok-net`, `web-mesh`, `build` |
