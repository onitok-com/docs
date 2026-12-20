# Certyfikaty TLS i dystrybucja CA

## Wariant A: Zero-Config (bez instalowania CA na urządzeniach)
Jeśli sieć ma dostęp do publicznego DNS (np. `*.lan.onitok.com` lub subdomena firmy), Caddy automatycznie pobiera prawdziwy certyfikat **Let’s Encrypt** przez wyzwanie **DNS-01** — urządzenia Windows, macOS, Linux, iOS i Android ufają mu od razu.

## Wariant B: Sieć odcięta / Offline (`*.onitok.internal`)
Wyeksportuj lokalny certyfikat Root CA z kontenera Caddy za pomocą `onitok-cli`:
```bash
onitok cert export --out ./ca-export
```
Wygeneruje to `onitok-root-ca.crt` oraz gotowe komendy dla każdego systemu:
- **Windows (GPO / PowerShell):** `certutil -addstore -f Root onitok-root-ca.crt`
- **macOS:** `sudo security add-trusted-cert -d -r trustRoot -k /Library/Keychains/System.keychain onitok-root-ca.crt`
- **Ubuntu / Debian:** `sudo cp onitok-root-ca.crt /usr/local/share/ca-certificates/ && sudo update-ca-certificates`
- **iOS / Android:** instalacja profilu CA w ustawieniach zaufanych certyfikatów.
