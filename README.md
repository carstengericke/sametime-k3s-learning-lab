# Sametime K3s Lab

Dokumentation auf Deutsch, HCL Cases auf Englisch. Markdown ist die führende Quelle; Word-Dateien sind Exporte.

- docs/: Architektur, Installation, Konfiguration, Betrieb, Troubleshooting
- technotes/: einzelne technische Erkenntnisse und Workarounds
- experiments/: bereinigte Versuchsberichte mit Grenzen der Evidenz
- cases/hcl/: Supportfälle mit lokaler ID, Status und später HCL-ID
- scripts/: eigene Skripte, nach Zweck sortiert
- config/: ausschließlich bereinigte Beispielkonfigurationen
- templates/: Vorlagen
- logs/: lokale Rohlogs, nicht versioniert

Keine Zugangsdaten, JWTs, privaten Schlüssel, Kubernetes Secrets, unbereinigten Logs oder HCL-Installationspakete einchecken. .gitignore ist nur eine zusätzliche Schutzmaßnahme. Vor jedem Commit git diff --cached prüfen.

Erster Case: [CASE-2026-001](cases/hcl/CASE-2026-001-mongodb-init-shutdown/case.md).

## Dokumentationsstandard

- Markdown (.md) ist das führende Dokumentationsformat.
- Markdown-Dateien sind die Single Source of Truth.
- DOCX, PDF und HTML sind generierte Ausgabeformate.
- Generierte Dokumente werden nicht versioniert.
- Interne Dokumentationen und Technotes werden auf Deutsch erstellt.
- HCL Support Cases werden auf Englisch erstellt.

<!-- learning-lab-project -->
## Sametime on K3s – Learning Lab

Ein schrittweises Schulungs- und Evaluierungsprojekt: zuerst Sametime auf einem Laptop zum Laufen bringen, danach Persistenz, Sicherheit, Betrieb und mögliche Produktionseignung untersuchen. Keine produktionsreife Referenzinstallation.

- [Projektvision](PROJECT.md)
- [Roadmap](ROADMAP.md)
- [Lernpfad](docs/learning/README.md)
- [Sametime 12.0.4 auf Rocky Linux 9 installieren](docs/installation/sametime-12.0.4-rocky9.md)
  - [Optional: Rocky-VM bei IONOS bereitstellen](docs/installation/ionos-rocky9-k3s.md)
- [Lab-Umgebung](docs/architecture/lab-environment.md)
- [Architekturentscheidungen](docs/architecture/decisions/ADR-0001-separate-development-and-validation-environments.md)
- [Aktueller Installationsstand](docs/installation/current-status.md)
- [Experiment EXP-2026-001](experiments/EXP-2026-001-sametime-startup-and-login-readiness.md)
- [Sicherheitsrahmen](SECURITY.md)
- [Dokumentationsstandard und Mitarbeit](CONTRIBUTING.md)
