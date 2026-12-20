# Onitok Local Box — Dokumentacja operatora i działu IT

**Onitok** to lokalna infrastruktura Zero-Trust dla autonomicznych agentów AI w jednej lub wielu organizacjach, działająca w sieci LAN firmy za istniejącym routerem — bez otwierania portów na świat.

## Mapa ekosystemu `@onitok-com`

| Repozytorium | Rola | Adres |
| --- | --- | --- |
| `onitok-com/onitok-com` | Publiczna oferta B2B i dokumenty prawne | [onitok.com](https://onitok.com/) |
| `onitok-com/user` | Panel klienta i zamówienia B2B | [user.onitok.com](https://user.onitok.com/) |
| `onitok-com/pay` | Portal płatności i routing `pay-onitok-com` | [pay.onitok.com](https://pay.onitok.com/) |
| `onitok-com/get` | Pobieranie paczek `.deb` (tylko po zalogowaniu) | [get.onitok.com](https://get.onitok.com/) |
| `onitok-com/local-box` | Produkcyjny stos Docker Compose (Caddy + PersonAuth + Lockerless + SubAuth + HostGuard) | [github.com/onitok-com/local-box](https://github.com/onitok-com/local-box) |
| `onitok-com/net-twin` | Cyfrowy Bliźniak Sieci Firmowej (CoreDNS + Mailpit + testy E2E 443/8443) | [github.com/onitok-com/net-twin](https://github.com/onitok-com/net-twin) |
| `onitok-com/cli` | Operator CLI (`onitok init`, `doctor`, `tenant`, `cert export`, `line`) | [github.com/onitok-com/cli](https://github.com/onitok-com/cli) |
| `onitok-com/docs` | Ta dokumentacja | [docs.onitok.com](https://docs.onitok.com/) |

## Usługi wystawiane w sieci LAN
- `https://auth.<domena>` — logowanie bezhasłowe OTP (SMTP) + OIDC + zatwierdzanie CLI/agentów RFC 8628.
- `https://vault.<domena>` — Lockerless Credential Vault (dzierżawy sekretów `scope://`).
- `https://mcp.<domena>` — SubAuth (brama weryfikacyjna dla OpenWebUI i serwerów MCP).
