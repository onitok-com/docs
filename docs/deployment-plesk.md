# Wdrożenie na produkcję Plesk i testy E2E

## Topologia katalogów na hoście `plesk`

### Domena `onitok.com` (`/var/www/vhosts/onitok.com/`)

| Katalog / Ścieżka | Repozytorium | Adres HTTPS / Przeznaczenie |
| --- | --- | --- |
| `httpdocs/` | `onitok-com/onitok-com` | `https://onitok.com/` (+ `legal/`) |
| `admin.onitok.com/` | `onitok-com/onitok-com` | `https://admin.onitok.com/` |
| `onitok-dsl-app/lib/` | `onitok-com/onitok-com` | Biblioteki PHP (`OnitokPageDsl`, `OnitokRenderer`, `OnitokAuth`, `OnitokOqllm`) |
| `onitok-dsl-private/` (`chmod 700`) | stan produkcyjny | Prywatny stan `versions.json`, `auth.config.php`, `oqllm.config.php` (nie nadpisywany przez deploy) |
| `docs.onitok.com/` | `onitok-com/docs` | `https://docs.onitok.com/` (statyczna witryna MkDocs + `llms.txt`) |
| `user.onitok.com/` + `onitok-user-app/lib/` + `onitok-user-private/` | `onitok-com/user` | `https://user.onitok.com/` |
| `pay.onitok.com/` + `onitok-pay-app/lib/` + `onitok-pay-private/` | `onitok-com/pay` | `https://pay.onitok.com/` |
| `get.onitok.com/` + `onitok-get-app/lib/` + `onitok-get-private/releases/` | `onitok-com/get` | `https://get.onitok.com/` (artefakty `.deb` poza webrootem) |

### Domena `onitok.net` (`/var/www/vhosts/onitok.net/`)

| Katalog | Repozytorium / Artefakt | Adres HTTPS |
| --- | --- | --- |
| `httpdocs/` | `onitok-com/onitok-net` (staged z `build`) | `https://onitok.net/` |
| `nano.onitok.net/` | `onitok-com/nano-onitok-net` | `https://nano.onitok.net/` |
| `pi.onitok.net/` | `onitok-com/pi-onitok-net` | `https://pi.onitok.net/` |
| `orin.onitok.net/` | `onitok-com/orin-onitok-net` | `https://orin.onitok.net/` |
| `get.onitok.net/` | `build/plesk/get-onitok-net-0.6.1-plesk.zip` | `https://get.onitok.net/` |
| `docs.onitok.net/` | `docs-onitok-net/public/` | `https://docs.onitok.net/` |
| `nas.onitok.net/` | `nas-onitok-net/public/` | `https://nas.onitok.net/` |

## Zasady bezpiecznego `rsync` i uprawnień Plesk

Wszystkie skrypty `deploy/publish-plesk.sh` muszą przestrzegać następujących reguł:

- **`rsync` bez nadpisywania właściciela i bez kasowania `.php-*`:** zawsze używać `-rlvz --no-owner --no-group --omit-dir-times --delete --exclude='.php-ini' --exclude='.php-version'` (chroni grupę `psaserv` katalogów głównych vhostów przed `403 Forbidden` i zachowuje konfigurację PHP Plesk; dla `onitok.net/httpdocs/` stosowany jest bezpieczny sync bez `--delete`).
- **Właściciele i uprawnienia (`onitok.com`):**
  - Katalogi vhostów (`httpdocs`, `admin.onitok.com`, `docs.onitok.com`, `user.onitok.com`, `pay.onitok.com`, `get.onitok.com`): `onitok.com_iph20yrpw5o:psaserv`, `chmod 750`.
  - Pliki publiczne i biblioteki: `onitok.com_iph20yrpw5o:psacln`, pliki `644`, podkatalogi `755` (wykluczyć `.php-ini`, `.php-version`).
  - Katalogi prywatne (`onitok-*-private`): `onitok.com_iph20yrpw5o:psacln`, `chmod 700`.
- **Właściciele (`onitok.net`):** `onitok.net_q6ycnhaazf:psaserv` dla katalogów głównych vhostów.
- **Zdalna weryfikacja składni PHP 8.3:** po synchronizacji uruchamiany jest `/opt/plesk/php/8.3/bin/php -l` na każdym pliku PHP aplikacji.
- **Publikacja dopiero po niezależnym merge:** zmiany w repozytoriach z profilem Validatora (`ifuri-validator-agent[bot]`) trafiają na produkcję wyłącznie z zaktualizowanej gałęzi `main`.

## Komendy publikacji (`make publish`)

| Repozytorium | Walidacja i testy | Publikacja na Plesk |
| --- | --- | --- |
| `onitok-com/onitok-com` | `make validate && make test` | `make publish` (weryfikuje `onitok.com`, `?op=config`, `?op=openapi`, `admin.onitok.com`) |
| `onitok-com/docs` | `make validate && make build` | `make publish` (weryfikuje `docs.onitok.com` i `llms.txt`) |
| `onitok-com/user` | `make validate && make test` | `make publish` (weryfikuje `healthz`, `catalog`, `company/lookup`, redirect OIDC) |
| `onitok-com/pay` | `make validate && make test` | `make publish` (weryfikuje bramkę `401`, `healthz`, `openapi`, redirect OIDC) |
| `onitok-com/get` | `make validate && make test` | `make publish` (synchronizuje `.deb` z `local-box/dist/`, weryfikuje `401` i `healthz`) |
| `nano`/`pi`/`orin-onitok-net` | weryfikacja statycznych plików | `bash deploy/publish-plesk.sh` (z `--exclude='.php-ini' --exclude='.php-version'` i `chmod 755` na podkatalogach) |
| `onitok-com/onitok-net` | `node --check`, `node --test`, `python3 -m unittest` | `bash deploy/publish-plesk.sh` (bezpieczny sync powłoki bez `--delete`, zachowujący WASM/ONNX/`/mesh/`) |

Kolejność przy równoczesnej publikacji `onitok-com` i `docs`: najpierw `onitok-com/onitok-com`, następnie `onitok-com/docs` (oba skrypty poprawnie zachowują właściciela `onitok.com_iph20yrpw5o:psaserv` na `docs.onitok.com`).

## Testy E2E w cyfrowym bliźniaku sieci (`onitok-com/net-twin`)

Przed wdrożeniem aktualizacji `local-box` lub `cli` uruchom testy E2E na nakładce `compose.twin.yml`:

```bash
cd /home/tom/github/onitok-com/net-twin
make validate      # walidacja AST project-ssot
make test-e2e      # 9/9 testów E2E na porcie ingress 443
make test-e2e-8443 # 9/9 testów E2E na niestandardowym porcie ingress 8443
make test-discover # test E2E onitok discover + TellMesh Web Push (dodaj --live-lan dla prawdziwej sieci LAN)
```
