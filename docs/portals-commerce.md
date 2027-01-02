# Portale `onitok.com` i oferta handlowa

Warstwa komercyjna i samoobsługowa `@onitok-com` działa jako zestaw odseparowanych aplikacji PHP 8.3 na serwerze Plesk (z prywatnymi katalogami danych poza webrootem i autoryzacją przez PersonAuth).

## `onitok.com` i `admin.onitok.com` (`onitok-com/onitok-com`)

Publiczna witryna ofertowa oraz panel administracyjny Studio NL → DSL:

- **Silnik `dsllm.onitok-page/2`:**
  - `app/lib/OnitokPageDsl.php` — deterministyczny parser poleceń NL (PL) → walidowany JSON (`dsllm.onitok-page/2` z automatyczną migracją starszych profili `v1`), atomowe zapisy rewizji w `onitok-dsl-private/versions.json` z sumami SHA-256, optymistycznym blokowaniem (`HTTP 409`) i rollbackiem.
  - `app/lib/OnitokRenderer.php` — generator HTML z pełnym escapowaniem (`htmlspecialchars`), dynamicznym menu, sekcjami (`hero`, `bezpieczenstwo`, `architektura`, `pakiety`, `kompatybilnosc`, `kontakt`) i motywami (`classic`, `compact`, `pricing-first`, `light`, `split-hero`).
  - `app/lib/OnitokAuth.php` — logowanie administratora do `admin.onitok.com` przez `personauth.com` (OIDC + PKCE S256, `client_id`: `admin-onitok-com`, `info@prototypowanie.pl`), ochrona CSRF (`X-DSLLM: 1` + `X-CSRF`).
  - `app/lib/OnitokOqllm.php` — przełączalny adapter proposal NL → DSL przez **`https://api.oqllm.com`** (domyślny model `oqlos/system-one-router`) i granty **`tellmesh.com`** (`tellmesh.grant-receipt/v1`, nagłówek `X-TellMesh-Grant`). Brak poświadczeń kończy się bezpiecznym błędem `HTTP 503`.
- **Publiczne endpointy `onitok.com`:**
  - `GET /` — aktualny HTML wyrenderowany z aktywnej rewizji DSL z nałożonymi cenami na żywo.
  - `GET /?op=config[&revision=N]` — aktywny (lub historyczny) JSON DSL.
  - `GET /?op=openapi` — specyfikacja OpenAPI 3.1.0.
  - `GET /legal/{terms,privacy,dpa,sla}.html` — dokumenty prawne zgodne z `wellmanifest/legal-lifecycle` (jurysdykcja PL/EU/EEA, RODO/GDPR).
- **Synchronizacja cen na żywo:**
  - Po stronie serwera: `OnitokPageDsl::overlayLiveOffers()` odpytuje `https://api.prototypowanie.pl/api.php?op=offers/channel&channel=pay-onitok-com` (z bezpiecznym fallbackiem do zapisanego profilu DSL).
  - Po stronie przeglądarki: widget `https://api.prototypowanie.pl/client/live-prices.js` z atrybutami `data-channel="pay-onitok-com"` i `data-offer-price="<id>"`.

## Aktualna oferta komercyjna (netto)

| Pakiet (`id`) | Model | Cena bazowa (netto) | Zakres i link zamówienia |
| --- | --- | --- | --- |
| **Onitok One** (`one`) | Subskrypcja miesięczna | **199 PLN / mies.** | 1 organizacja (tenant), nielimitowani użytkownicy LAN, PersonAuth + Lockerless + SubAuth + Caddy, obsługa `nano`/`pi`/`orin.onitok.net`, SMTP OTP i aktualizacje bezpieczeństwa. Zamówienie: `https://user.onitok.com/?plan=one` |
| **Onitok Multi Mesh** (`multi`) | Subskrypcja miesięczna | **499 PLN / mies.** | Multi-tenant z izolacją `scope://`, szyfrowana sieć mesh między oddziałami/klientami, zarządzanie flotą węzłów `onitok.net`, sesje przeglądarkowe `session://`, `grant://` i lokalny LLM, SLA MSP. Zamówienie: `https://user.onitok.com/?plan=multi` |
| **Sprzęt `onitok.net`** (`hardware-only`) | Zakup jednorazowy | **od 300 PLN / szt.** | Samodzielne urządzenia bez subskrypcji (wysyłka PL 0 PLN / UE 49 PLN): `nano.onitok.net` (**300 PLN**), `pi.onitok.net` (**900 PLN**), `orin.onitok.net` (**2 900 PLN**). Zamówienie: `https://user.onitok.com/?plan=hardware-only&device=<slug>` |

## `user.onitok.com` (`onitok-com/user`)

- Profil **`membership-before-payment`** (`wellmanifest/saas-lifecycle`) — każdy zweryfikowany użytkownik PersonAuth może utworzyć zamówienie.
- Logowanie OIDC + PKCE S256 (`client_id`: `user-onitok-com`).
- Synchronizacja katalogu na żywo z `versions.json` (lub `https://onitok.com/?op=config`).
- Wyszukiwanie danych firmy po NIP (`api.php?op=company/lookup&nip=...`).
- Kalkulator VAT B2B: PL **23%**, VAT-UE **0% Reverse Charge**, eksport poza UE **0%**.
- Podpisany protokół przekazania płatności do `pay.onitok.com` (`sessions/create`), weryfikacja webhooków HMAC w `api.php?op=pay/webhook` oraz wydawanie podpisanych poświadczeń **`onitok.entitlement/v1`**.

## `pay.onitok.com` (`onitok-com/pay`)

- Niezależny, neutralny względem operatora portal płatności (kanał `pay-onitok-com`, geo-routing przez `https://api.prototypowanie.pl`).
- **Bramka auth-only:** niezalogowane żądania do strony głównej i chronionych endpointów (np. `/api.php?op=providers`) zwracają **`HTTP 401`**.
- Protokół merchant HMAC-SHA256 (`X-Merchant-Id`, `X-Pay-Timestamp`, `X-Pay-Signature`) dla `sessions/create`, `sessions/status` oraz powiadomień zwrotnych.
- **Fail-closed adaptery PSP:** Stripe Checkout (`api.php?op=webhook/stripe`), Przelewy24 (`SHA-384`), PayU, Tpay — weryfikacja podpisu na raw body.
- Obsługa **B2B Proforma** oraz trybu **Sandbox (`is_live = 0`)**.

## `get.onitok.com` (`onitok-com/get`)

- Portal dystrybucji infrastruktury (`.deb`) wyłącznie dla zalogowanych użytkowników PersonAuth (`client_id`: `get-onitok-com`, OIDC + PKCE S256).
- Bez sesji endpointy `releases`, `download`, `tokens/*`, `downloads` zwracają `HTTP 401`.
- Generowanie **15-minutowych tokenów Bearer CLI** do bezpiecznego pobrania paczki przez `curl` na serwerze docelowym.
- Pełny audyt pobrań w SQLite; binaria `.deb` (`onitok-infra_0.2.1_all.deb`) przechowywane są poza webrootem w `onitok-get-private/releases/`.

## Ujednolicona stopka ekosystemu i widget `PortalMenu`

Wszystkie portale `@onitok-com` wdrażają dwuwarstwowy standard nawigacji międzyportalowej:

1. **Statyczna stopka `<footer class="onitok-portal-footer">`** — działa również offline i zawiera 4 grupy linków: portale `onitok.com` (w tym `https://status.onitok.com/`), ekosystem `onitok.net` (w tym `https://status.onitok.net/`), infrastrukturę i tożsamość (`PersonAuth SSO`, katalog `https://personauth.com/api/v1/portal/menu`, `https://status.personauth.com/`, `semcod/portalhub`, `semcod/portalmenu`) oraz dokumenty prawne i kontakt.
2. **Osadzony widget `semcod/portalmenu` v0.3.0** (pinowany na niezmiennym commicie CDN `9edbccfa3a311e5256540c6ff184ab5e3ac38edd`):
   ```html
   <script src="https://cdn.jsdelivr.net/gh/semcod/portalmenu@9edbccfa3a311e5256540c6ff184ab5e3ac38edd/portalmenu.js"
           data-portalmenu data-title="PortalHub • PersonAuth" defer></script>
   ```
   Widget pobiera na żywo katalog `wellmanifest.portal/menu/v1` z `https://personauth.com/api/v1/portal/menu` (`CORS *`, `credentials: 'omit'`) w izolowanym Shadow DOM jako wyszukiwalną szufladę **PortalHub • PersonAuth**.

## Portale `status.*`, utwardzenie CSP/HSTS i alerty incydentów (Anonflow)

- **4 publiczne portale statusowe (`wellmanifest.status/public-portal/v1`):**
  - `https://status.onitok.com/` (`onitok-com/onitok-com`)
  - `https://status.onitok.net/` (`onitok-com/onitok-net`)
  - `https://status.personauth.com/` (`personauth/personauth-com`)
  - `https://status.anonflow.com/` (`anonflow-com/anonflow-handoff`)
  - Każdy portal działa ze stałą, odporną na SSRF allowlistą (wyłącznie `GET` po HTTPS), wystawia `/health.php` oraz `/status.json`, liczy deterministyczny SHA-256 `release_fingerprint` i posiada certyfikat Let's Encrypt z dokładnym SAN.
- **Standard nagłówków bezpieczeństwa:**
  - Bezwarunkowy `Strict-Transport-Security: max-age=31536000` (również na endpointach JSON i za reverse proxy Plesk nginx), `X-Content-Type-Options: nosniff`, `Referrer-Policy: no-referrer`, `X-Frame-Options: DENY` oraz usunięty nagłówek `X-Powered-By`.
  - Aplikacje PHP (`onitok.com`, `admin.onitok.com`, `user.onitok.com`, `pay.onitok.com`, `get.onitok.com`, `pay.personauth.com`) używają generowanego per-request nonce CSP w `script-src` bez `'unsafe-inline'`.
  - Statyczne portale `onitok.net` (`onitok.net`, `nano/pi/orin.onitok.net`) działają bez `'unsafe-inline'` w `script-src` (z zachowanym `'wasm-unsafe-eval'` wyłącznie tam, gdzie uruchamiany jest WASM/PageVM).
  - Dokumentacje MkDocs (`docs.onitok.com`, `docs.personauth.com`) używają dokładnych hashy SHA-256 dla skryptów inline oraz `font: false` (brak zewnętrznych zapytań do Google Fonts).
- **Ciągłe monitorowanie i alerty bez sekretów:**
  - `wellmanifest/status/standard/public_portal_scaffold.py --watch-health` okresowo odpytuje wszystkie 4 portale `https://status.*/health.php` (kod wyjścia `0` = zdrowe, `2` = incydent) i w razie degradacji generuje pozbawiony sekretów payload `anonflow.interaction/v2` (`purpose: tellmesh`, `authority: false`) dla `anonflow-com`.

