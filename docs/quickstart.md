# Szybki start (15 minut za istniejącym routerem)

1. **Podłącz hosta/VM do sieci LAN** (DHCP z rezerwacją IP lub statyczny adres, np. `192.168.1.50`). Nie otwieraj portów na routerze.
2. **Wygeneruj konfigurację za pomocą `onitok-cli`:**
   ```bash
   onitok init --dir /opt/onitok/local-box \
     --domain onitok.internal \
     --tenant firma-xyz \
     --smtp-host mail.firma.pl --smtp-port 587 --smtp-encryption starttls
   onitok doctor --dir /opt/onitok/local-box
   ```
3. **Uruchom stos produkcyjny:**
   ```bash
   cd /opt/onitok/local-box
   make config-check
   make up
   ```
4. **Skonfiguruj wildcard DNS na routerze / AD** (`*.onitok.internal -> 192.168.1.50`) i opcjonalnie rozprowadź certyfikat CA poleceniem `onitok cert export`.
