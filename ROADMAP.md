# Roadmap

Stand: 2026-12-05

| Phase | Lernziel | Meilenstein | Status |
|---|---|---|---|
| 1 | Basic Installation | Zwei Benutzer chatten | In Arbeit |
| 2 | Persistence | Daten über Pod-Neuerstellung erhalten und Restore testen | Teilweise vorbereitet |
| 3 | Security | Sicherheitsmaßnahmen nachvollziehbar testen | Offen |
| 4 | Operations | Wartung, Upgrade und Recovery reproduzieren | Offen |
| 5 | Production Readiness | Eignung und Supportfähigkeit bewerten | Offen |

## Aktuelle Prioritäten
- [x] OpenLDAP-Imageproblem lösen (Lab-Workaround; Administrator-Bind und Suche geprüft)
- [ ] Traefik und Sametime-Ingress integrieren
- [ ] HTTPS für das Lab bereitstellen
- [ ] Zwei Testbenutzer anmelden und Chat testen
- [ ] Installationsanleitung reproduzierbar dokumentieren
- [ ] Meilenstein v0.2.0 nach erfolgreichem Funktionstest markieren

MongoDB-Migration und LDAP-Persistenz folgen in Phase 2. Authentifizierung, Netzwerkisolation und weitergehende Härtung folgen in Phase 3. Kritische Risiken können ein Vorziehen von Maßnahmen erfordern.

Siehe [Lernpfad](docs/learning/README.md) und [Installationsstand](docs/installation/current-status.md).

<!-- ldap-user-bind-pending -->
- [ ] LDAP-Bind als beide Testbenutzer prüfen

## Zwischenmeilenstein v0.1.1

Basisinfrastruktur betriebsbereit. Phase 1 bleibt offen; UserInfo, Policies und Chat siehe BACKLOG.md. Beide LDAP-Binds und Traefik/HTTPS erfolgreich geprüft.
