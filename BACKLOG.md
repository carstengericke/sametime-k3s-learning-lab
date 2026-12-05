# Backlog

Stand: 2026-12-05. Phase 1 wird erst nach erfolgreichem Chat-Test abgeschlossen.

| ID | Aufgabe | Phase | Status |
|---|---|---|---|
| BL-001 | UserInfo-Konfiguration und Directory Resolution untersuchen | 1 | Offen; späterer Login erfolgreich, frühere Ursache ungeklärt |
| BL-002 | Policies und Benutzerzuordnung prüfen; Ursache nicht bestätigt | 1 | Offen |
| BL-003 | Webclient-Anmeldung und Zwei-Benutzer-Chat validieren | 1 | Offen |
| BL-004 | OpenLDAP-Patch dauerhaft in Helm integrieren | 2/4 | Offen |
| BL-005 | MongoDB auf PVC migrieren | 2 | Offen |
| BL-006 | MongoDB Restore praktisch validieren | 2 | Offen |
| BL-007 | OpenLDAP-Persistenz und Restore validieren | 2 | Offen |
| BL-008 | AppArmor-Profil und Signalblockierung untersuchen | 3 | Offen |
| BL-009 | Secrets und offengelegte Zugangsdaten rotieren | 3 | Offen |
| BL-010 | Eigene CA und Zertifikatsmanagement | 3 | Offen |
| BL-011 | Network Policies und MongoDB-Authentifizierung | 3 | Offen |
| BL-012 | Traefik-Sicherheit und NGINX-Kompatibilität | 3 | Offen |
| BL-013 | Ressourcenverbrauch optimieren | 4 | Offen |
| BL-014 | Reproduzierbare Helm-Deployments | 4 | Offen |
| BL-015 | Upgrade 12.0.4 | 4 | Offen |
| BL-016 | GitHub-Basismigration inklusive Prüfung der Git-Historie | Übergreifend | Erledigt; laufende Pre-Push-Prüfung bleibt Pflicht |
| BL-017 | Produktive Eignung und HCL-Supportfähigkeit | 5 | Offen |
| BL-018 | Community-Startursache, Proxy-Readiness und HTTP-Status untersuchen | 1/4 | Offen |
| BL-019 | Hetzner-VM, OS, HCL-Support und Codex-SSH vor Bereitstellung klären | Übergreifend | Offen; keine Cloud-Ressourcen erstellt |
| BL-020 | Tutorial unabhängig auf unverändertem `devlab01` validieren | 1/4 | Offen |

## BL-008 – Teilaufgaben

Grundlagen und lesende Bestandsaufnahme abgeschlossen. Offen: RuntimeDefault und Profile Stacking, SIGTERM/SIGURG, ptrace, unabhängige Reproduktion, gezielte Profile, Abhilfe und positive/negative Sicherheitstests. Keine Änderungen am laufenden Cluster.

## Pre-Cloud-Blocker

BL-019 ist vor jeder Cloud-Bereitstellung zu bearbeiten. Die Bereitstellung selbst gehört nicht zum Meilenstein v0.1.2. Für Persistenztests gelten BL-005 bis BL-007; weder der erzwungene K3s-Neustart noch ein Host-Reboot liefern bislang einen Persistenznachweis.
