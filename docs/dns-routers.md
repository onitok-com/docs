# Routery i DNS (Windows, macOS, Linux, iOS, Android)

## Dlaczego NIE wolno używać `.local`
Domena `.local` jest zarezerwowana przez **RFC 6762** dla multicast mDNS (Bonjour/Avahi). Na macOS, iOS, Androidzie i Linuksie subdomeny typu `auth.onitok.local` nie rozwiązują się stabilnie przez firmowy DNS. Używaj wyłącznie **`.internal`** lub domeny publicznej (np. **`*.lan.onitok.com`**).

## Konfiguracja najpopularniejszych routerów i serwerów DNS

### 1. MikroTik RouterOS (DNS Static Regex)
```routeros
/ip dns static add regexp="^(.*\\.)?onitok\\.internal\$" address=192.168.1.50 type=A
```

### 2. UniFi / OpenWrt / dnsmasq
W pliku konfiguracyjnym `dnsmasq`:
```text
address=/onitok.internal/192.168.1.50
```

### 3. Windows Server Active Directory DNS
1. Utwórz nową strefę podstawową (`Forward Lookup Zone`): `onitok.internal`.
2. Dodaj rekord wildcard `*` typu `A` wskazujący na `192.168.1.50`.
3. Nie dodawaj rekordów `AAAA`, chyba że Local Box ma przypisany statyczny adres IPv6.

### 4. Dual-Stack (`A` + `AAAA NOERROR`)
Jeśli uruchamiasz własny serwer DNS (np. CoreDNS w `net-twin`), musi on odpowiadać `NOERROR` (pusta odpowiedź) na zapytania `AAAA`. Zwracanie `SERVFAIL` przerywa połączenia na systemach dual-stack.
