# Onitok — Dokumentacja architektury, zależności i wdrożenia

**Onitok** to lokalna infrastruktura Zero-Trust dla autonomicznych agentów AI w jednej lub wielu organizacjach, działająca w sieci LAN firmy za istniejącym routerem — bez otwierania portów na świat i bez wysyłania haseł do chmury.

Dokumentacja obejmuje cały ekosystem **@onitok-com** (29 repozytoriów i modułów) podzielony na trzy warstwy:

## Architektura warstwowa ekosystemu

1. **Warstwa komercyjna i portale SaaS (`*.onitok.com` na Plesk):**
   - [onitok.com](https://onitok.com/) i [admin.onitok.com](https://admin.onitok.com/) — dynamiczna oferta `dsllm.onitok-page/2`, studio NL → DSL, live cennik z `api.prototypowanie.pl` i dokumenty prawne `/legal/*`.
   - [user.onitok.com](https://user.onitok.com/) — panel klienta (PersonAuth OIDC+PKCE), lookup NIP, kalkulator VAT B2B, zamówienia i poświadczenia `onitok.entitlement/v1`.
   - [pay.onitok.com](https://pay.onitok.com/) — niezależny portal płatności (kanał `pay-onitok-com`, HMAC-SHA256, B2B Proforma, Sandbox oraz fail-closed adaptery Stripe / Przelewy24 / PayU / Tpay).
   - [get.onitok.com](https://get.onitok.com/) — chroniony portal pobierania paczek `.deb` (`onitok-infra`) z 15-minutowymi tokenami Bearer CLI.
   - [docs.onitok.com](https://docs.onitok.com/) — niniejsza dokumentacja operatora i działu IT.

2. **Warstwa infrastruktury On-Premise:**
   - `onitok-com/local-box` — produkcyjny stos Docker Compose (Caddy + PersonAuth + Lockerless + SubAuth + HostGuard), dystrybuowany także jako paczka **`onitok-infra_0.2.1_all.deb`**.
   - `onitok-com/cli` — bezależnościowy operator CLI (`onitok`) w Pythonie 3.11+.
   - `onitok-com/net-twin` — cyfrowy bliźniak sieci firmowej (CoreDNS dual-stack + Mailpit, testy E2E 18/18 na portach `443` i `8443` oraz `test-discover`).
   - `onitok-com/profile-bridge` (`0.8.0-dev`) — współdzielony interfejs szyfrowanych profili i lokalny adapter do `local-box` / `onitok` CLI.

3. **Warstwa sprzętowa, firmware i mesh (`onitok.net`, Workspace 0.6.0 / 0.6.1):**
   - Witryny i węzły webowe: [onitok.net](https://onitok.net/), [nano.onitok.net](https://nano.onitok.net/), [pi.onitok.net](https://pi.onitok.net/), [orin.onitok.net](https://orin.onitok.net/), [get.onitok.net](https://get.onitok.net/), [docs.onitok.net](https://docs.onitok.net/), `nas.onitok.net`, `web-mesh`, `digitname-import`.
   - Firmware, aplikacje natywne i pipeline: `esp32-p4`, `esphome`, `pi`, `host`, `android`, `ios`, `oqllm-edge`, `tellmesh-bridge`, `build`, `release`.

## Szybka nawigacja po dokumentacji

| Dział | Zawartość |
| --- | --- |
| [Ekosystem i repozytoria](ecosystem.md) | Pełny spis wszystkich 29 repozytoriów/modułów `@onitok-com` z rolą, scope i technologią |
| [Architektura i zależności](dependencies.md) | Mapa zależności wewnętrznych, komponentów zewnętrznych (ADOPT) oraz narzędzi budowania |
| [Portale `onitok.com` i oferta](portals-commerce.md) | Architektura `onitok.com`, `admin`, `user`, `pay`, `get` oraz aktualne pakiety i ceny |
| [Szybki start (15 min)](quickstart.md) | Instalacja z paczki `onitok-infra_0.2.1_all.deb` lub ze źródeł + skanowanie LAN |
| [Onitok CLI](cli.md) | Wszystkie komendy operatora `onitok` (`init`, `doctor`, `hostguard`, `tenant`, `cert`, `discover`, `line`) |
| [Sprzęt i ekosystem `onitok.net`](hardware-onitok-net.md) | Urządzenia NANO/PI/ORIN, firmware `esp32-p4`/`esphome`, aplikacje `host`/`android`/`ios`, `web-mesh`, `build`/`release` |
| [Wdrożenie Plesk i testy E2E](deployment-plesk.md) | Topologia katalogów Plesk, bezpieczny `rsync`, uprawnienia i uruchamianie testów `net-twin` |
| [Standardy i bezpieczeństwo](standards.md) | Zaadoptowane standardy domenowe, infrastrukturalne i governance `wellmanifest/*` |

## Usługi wystawiane w sieci LAN (Onitok Local Box)

- `https://auth.<domena>` — logowanie bezhasłowe OTP (SMTP) + OIDC + PKCE S256 + zatwierdzanie CLI/agentów RFC 8628.
- `https://vault.<domena>` — Lockerless Credential Vault (dzierżawy sekretów `scope://`).
- `https://mcp.<domena>` — SubAuth (brama weryfikacyjna dla OpenWebUI i serwerów MCP na porcie wewnętrznym `8197`).
