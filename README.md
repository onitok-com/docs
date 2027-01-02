# onitok-com/docs

Dokumentacja architektury, zależności, wdrożenia i operacji całego ekosystemu **@onitok-com** publikowana pod **[docs.onitok.com](https://docs.onitok.com/)** (MkDocs Material + `llms.txt`).

Obejmuje wszystkie 29 repozytoriów i modułów ekosystemu: portale komercyjne i SaaS (`*.onitok.com`), stos On-Premise (`local-box`, `cli`, `net-twin`, `profile-bridge`), warstwę sprzętową i mesh (`onitok.net`, `nano`/`pi`/`orin.onitok.net`, `esp32-p4`, `esphome`, `host`, `android`, `ios`, `web-mesh`, `oqllm-edge`, `tellmesh-bridge`, `build`, `release`), pełną mapę zależności zewnętrznych oraz procedury wdrożenia na Plesk.

```bash
make validate   # walidacja AST project-ssot
make build      # budowanie statyczne (mkdocs build --strict)
make publish    # publikacja na Plesk prototypowanie.pl (docs.onitok.com)
```

- [Spis dokumentacji (`docs/README.md`)](docs/README.md)
- [Katalog błędów (`errors/README.md`)](errors/README.md)
