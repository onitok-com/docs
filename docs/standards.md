# Standardy Wellmanifest i bezpieczeństwo

Ekosystem **@onitok-com** adoptuje normatywne standardy `wellmanifest/*` w dwóch warstwach: domenowo-produktowej oraz infrastrukturalno-zarządczej (`wellman` baseline + Plesk).

## Standardy produktowe i domenowe

| Standard | Repozytoria w `@onitok-com` | Zastosowanie |
| --- | --- | --- |
| `wellmanifest/legal-lifecycle` | `onitok-com` | Jurysdykcja PL/EU/EEA, RODO/DPA, licencje (`ssot/legal-policy.json`, `/legal/*.html`) |
| `wellmanifest/product-lifecycle` | `onitok-com` | Wersjonowany katalog oferty (`ssot/product-catalog.json` v2.0.0: `one`, `multi`, `hardware-only` z węzłami `nano`/`pi`/`orin.onitok.net`) |
| `wellmanifest/saas-lifecycle` | `onitok-com`, `user`, `pay` | Neutralność płatnicza, profil `membership-before-payment`, separacja portalu płatności (`ssot/saas-offer.json`) |
| `wellmanifest/auth-lifecycle` | `local-box`, portale z baseline | Profile AuthN (`otp-email`, `session-continue`, OIDC + PKCE S256, RFC 8628), fail-closed |
| `wellmanifest/authority-lifecycle` | `local-box` | Dzierżawy `scope://`, brak eskalacji uprawnień przez agenta, zero haseł w promptach |
| `wellmanifest/data-plane` | `local-box` | `sqlite-embedded-es-v1`, `low-ram-v1`, Redis wyłączony domyślnie |
| `wellmanifest/data-gateway` | `local-box`, `cli` | Format `data-plane.line/v1`, odrzucanie nieznanych operacji (`GW-UNSUPPORTED-001`) |
| `wellmanifest/hostguard` | `local-box`, `cli`, `get` | Limity `low-ram-v1`, polityka `wellmanifest.hostguard/policy/v1`, `systemd-oomd` |
| `wellmanifest/scope` | Moduły `onitok.net` (`release`, `build`, `esp32-p4`, itd.) | Schematy `wellmanifest.scope/project-tree/v1` i `wellmanifest.scope/service-catalog/v1` (`scope://onitok.net/onitok-com/*`) |

## Standardy infrastrukturalne i governance (`wellman` baseline + Plesk)

| Standard | Zakres | Zastosowanie |
| --- | --- | --- |
| `wellmanifest/project-ssot` | Wszystkie repozytoria z `ssot/` | Kanoniczny JSON AST (`wellmanifest.project-ssot/v1`), README jako projekcja |
| `wellmanifest/plesk` | `onitok-com`, `docs`, `user`, `pay`, `get` | Rejestracja i kontrakty publikacji na serwerach Plesk (`deploy/publish-plesk.sh`) |
| `wellmanifest/docs` | `onitok-com`, `docs`, `user`, `pay`, `get`, `.github` | Struktura i walidacja dokumentacji projektowej (`docs/README.md`, `.governance/docs.json`) |
| `wellmanifest/logs` | `user`, `pay`, `get` oraz baseline | Katalogi błędów (`errors/README.md`) i audyt zdarzeń |
| `wellmanifest/poa` | `local-box`, `net-twin`, `cli` | Dowody weryfikacji i testy E2E |
| `wellmanifest/secrets` | `cli` oraz baseline | Ochrona sekretów (`.env` `0600`, brak sekretów w repo, pliki `*-private` `0700`) |
| `wellmanifest/usermanual` | `docs` | Wymaganie instrukcji użytkownika w `.governance/standard-requirements.json` |
| `wellmanifest/new-project` | Wszystkie repozytoria z `.governance/` | Zasady repozytorium, lokalne CI i niezależna publikacja |
| `wellmanifest/git-lifecycle` | Baseline | Kontrola gałęzi i historii Git |
| `wellmanifest/lifecycle` | Baseline | Cykl życia komponentów i wydań |
| `wellmanifest/merge` | Baseline | Granica aktora merge (`ifuri-validator-agent[bot]`) |
| `wellmanifest/ticket-lifecycle` | Baseline | Praca na biletach i izolowanych gałęziach `ticket/NNN-*` |
| `wellmanifest/validation-attestation` | Baseline | Wymaganie weryfikacji exact-head przed scaleniem |
| `wellmanifest/worktrees` | Baseline | Izolowane worktrees pod `<primary>/.worktrees/ticket-NNN--description` |

## Weryfikacja zgodności

```bash
make validate   # walidacja AST project-ssot oraz katalogów JSON
wellman check   # kontrola zarejestrowanych standardów w repozytorium
```

> Uwaga: rejestracja wymagania w `.governance/standard-requirements.json` nie jest sama w sobie potwierdzeniem zgodności — każdy standard weryfikowany jest własnym narzędziem conformance.
