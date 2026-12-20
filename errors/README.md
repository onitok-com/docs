# Katalog błędów (`onitok-com/docs`)

| Kod | Objaw | Przyczyna | Rozwiązanie |
| --- | --- | --- | --- |
| `ERR-DOCS-BUILD-001` | `mkdocs build --strict` kończy się błędem | Brakująca strona w `nav:` lub zepsuty link względny | Naprawić ścieżki w `mkdocs.yml` i `docs/*.md` |
| `ERR-DOCS-PLESK-002` | `https://docs.onitok.com/` pokazuje stronę domyślną lub `403` | Niepoprawny właściciel lub brak syncu `site/` | Uruchomić `make publish` (ustawia `onitok.com_iph20yrpw5o:psacln`) |
