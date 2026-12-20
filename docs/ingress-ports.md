# Porty Ingress (`443` oraz niestandardowe np. `8443`)

Domyślnie jedynym wystawionym portem Local Boxa jest `443` (`INGRESS_HTTPS_PORT=443`).
Jeśli na maszynie klienta port `443` jest już zajęty:

1. Ustaw w `.env`: `INGRESS_HTTPS_PORT=8443`.
2. Caddy, `personauth.config.php` (`issuer`, `redirect_uris`) oraz `lockerless.config.php` automatycznie dołączą `:8443` do adresów URL.
3. Zweryfikuj poprawność działania przed wdrożeniem w `onitok-com/net-twin`:
   ```bash
   make test-e2e-8443
   ```
