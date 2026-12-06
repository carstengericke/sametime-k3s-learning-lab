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
- [x] Traefik und Sametime-Ingress integrieren
- [x] HTTPS für das Lab bereitstellen
- [x] Mindestens einen erfolgreichen HTTP-200-Login beobachten
- [x] Beide Testbenutzer einzeln im Rocky-Lab anmelden
- [ ] Chat zwischen beiden Testbenutzern prüfen
- [ ] Verzögerten Community-Start und Ende-zu-Ende-Readiness untersuchen
- [x] Rocky-Installationsablauf dokumentieren und Neuaufbau im Entwicklungslab erproben
- [x] Cloud-Entwicklungsreferenz mit Rocky Linux und Sametime 12.0.4 bereitstellen
- [ ] Tutorial unabhängig auf `devlab01` validieren
- [ ] Meilenstein v0.2.0 nach erfolgreichem Funktionstest markieren

MongoDB-Migration und LDAP-Persistenz folgen in Phase 2. Authentifizierung, Netzwerkisolation und weitergehende Härtung folgen in Phase 3. Kritische Risiken können ein Vorziehen von Maßnahmen erfordern.

Siehe [Lernpfad](docs/learning/README.md) und [Installationsstand](docs/installation/current-status.md).

<!-- ldap-user-bind-validated -->
- [x] LDAP-Bind als beide Testbenutzer prüfen

## Zwischenmeilenstein v0.1.1

Basisinfrastruktur betriebsbereit. Phase 1 bleibt offen; UserInfo, Policies und Chat siehe BACKLOG.md. Beide LDAP-Binds und Traefik/HTTPS erfolgreich geprüft.

## Pre-Cloud-Meilenstein v0.1.2 – Exploratory Lab Baseline

Zur Freigabe vorbereitet: Git-Backup und sichere Migration auf die öffentliche Historie, Multi-Workstation-Ablauf, Experiment EXP-2026-001, dokumentiertes Startup-/Readiness-Risiko, Persistenzgrenzen sowie die Trennung von Entwicklungs- und Validierungsumgebung. Der Meilenstein erstellt keine Cloud-Ressourcen. Commit und Tag `v0.1.2` erfolgen erst nach Review und ausdrücklicher Freigabe.

Die offenen Punkte der inzwischen eingerichteten Cloud-Entwicklungsreferenz stehen in [ADR-0001](docs/architecture/decisions/ADR-0001-separate-development-and-validation-environments.md).
