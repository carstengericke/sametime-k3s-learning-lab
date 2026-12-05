# Backlog

Stand: 2026-12-05. Alle folgenden Aufgaben sind offen. Phase 1 wird erst nach erfolgreichem Chat-Test abgeschlossen.

| ID | Aufgabe | Phase |
|---|---|---|
| BL-001 | UserInfo-Konfiguration und Directory Resolution untersuchen | 1 |
| BL-002 | Policies und Benutzerzuordnung prüfen; Ursache nicht bestätigt | 1 |
| BL-003 | Webclient-Anmeldung und Zwei-Benutzer-Chat validieren | 1 |
| BL-004 | OpenLDAP-Patch dauerhaft in Helm integrieren | 2/4 |
| BL-005 | MongoDB auf PVC migrieren | 2 |
| BL-006 | MongoDB Restore praktisch validieren | 2 |
| BL-007 | OpenLDAP-Persistenz | 2 |
| BL-008 | AppArmor-Profil und Signalblockierung untersuchen | 3 |
| BL-009 | Secrets und offengelegte Zugangsdaten rotieren | 3 |
| BL-010 | Eigene CA und Zertifikatsmanagement | 3 |
| BL-011 | Network Policies und MongoDB-Authentifizierung | 3 |
| BL-012 | Traefik-Sicherheit und NGINX-Kompatibilität | 3 |
| BL-013 | Ressourcenverbrauch optimieren | 4 |
| BL-014 | Reproduzierbare Helm-Deployments | 4 |
| BL-015 | Upgrade 12.0.4 | 4 |
| BL-016 | GitHub-Veröffentlichung inklusive Prüfung der Git-Historie | Übergreifend |
| BL-017 | Produktive Eignung und HCL-Supportfähigkeit | 5 |

## BL-008 – Teilaufgaben

Grundlagen und lesende Bestandsaufnahme abgeschlossen. Offen: RuntimeDefault und Profile Stacking, SIGTERM/SIGURG, ptrace, unabhängige Reproduktion, gezielte Profile, Abhilfe und positive/negative Sicherheitstests. Keine Änderungen am laufenden Cluster.
