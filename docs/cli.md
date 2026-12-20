# Onitok CLI (`onitok`)

Bezależnościowy operator CLI w Pythonie 3.11+ ([github.com/onitok-com/cli](https://github.com/onitok-com/cli)).

## Główne komendy
- `onitok init --dir <katalog> --domain <domena> --tenant <slug> [--port 443|8443]` — tworzy `.env` (`chmod 0600`) z losowym `MCP_API_TOKEN`. Odrzuca domeny `.local`.
- `onitok doctor --dir <katalog> [--json]` — weryfikuje obecność Dockera, plików konfiguracyjnych i siłę tokenu.
- `onitok tenant add --slug <slug> --name <nazwa> --scope scope://onitok/<slug>/default` — rejestruje organizację z walidacją gramatyki `scope://`.
- `onitok cert export --out ./ca-export` — eksportuje certyfikat CA i skrypty instalacyjne dla 5 systemów OS.
- `onitok line '<op>: <obiekt> <json>'` — wykonuje polecenia w formacie `data-plane.line/v1` (`wellmanifest/data-gateway`).
