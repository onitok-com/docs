# Szybki start (15 minut za istniejącym routerem)

## Opcja A: Instalacja z paczki `.deb` (zalecana na Debian / Ubuntu)

1. **Pobierz `onitok-infra_*.deb` po zalogowaniu PersonAuth** z [get.onitok.com](https://get.onitok.com/) (na PC lub bezpośrednio przez token CLI na serwerze).
2. **Zainstaluj i zainicjuj infrastrukturę oraz `wellmanifest/hostguard`:**
   ```bash
   sudo apt-get install -y ./onitok-infra_0.2.0_all.deb
   sudo onitok init --dir /opt/onitok/local-box \
     --domain onitok.internal --tenant firma-xyz \
     --smtp-host mail.firma.pl --smtp-port 587 --smtp-encryption starttls
   sudo onitok doctor --dir /opt/onitok/local-box
   sudo onitok hostguard check --dir /opt/onitok/local-box
   sudo systemctl enable --now onitok-local-box.service onitok-hostguard.timer
   ```

## Opcja B: Instalacja ze źródeł (`local-box`)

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
