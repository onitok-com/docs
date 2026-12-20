# Standardy Wellmanifest i bezpieczeństwo

Ekosystem `@onitok-com` wdraża 8 normatywnych standardów `wellmanifest/*`:

| Standard | Repozytorium w `@onitok-com` | Zastosowanie |
| --- | --- | --- |
| `legal-lifecycle` | `onitok-com` | Jurysdykcja PL/EU/EEA, RODO/DPA, licencje (`ssot/legal-policy.json`) |
| `product-lifecycle` | `onitok-com` | Wersjonowany katalog 4 pakietów (`ssot/product-catalog.json`) |
| `saas-lifecycle` | `onitok-com` | Neutralny płatniczo model oferty, profil `membership-before-payment` |
| `auth-lifecycle` | `local-box` | Profile AuthN (`otp-email`, `session-continue`), fail-closed |
| `authority-lifecycle` | `local-box` | Dzierżawy `scope://`, brak eskalacji uprawnień przez agenta |
| `data-plane` | `local-box` | `sqlite-embedded-es-v1`, `low-ram-v1`, Redis wyłączony domyślnie |
| `data-gateway` | `local-box`, `cli` | Format `data-plane.line/v1`, odrzucanie nieznanych operacji (`GW-UNSUPPORTED-001`) |
| `hostguard` | `local-box`, `cli`, `get` | Limity `low-ram-v1`, polityka `wellmanifest.hostguard/policy/v1`, `systemd-oomd` |
| `project-ssot` | wszystkie repo | Kanoniczny JSON AST (`wellmanifest.project-ssot/v1`), README jako projekcja |
