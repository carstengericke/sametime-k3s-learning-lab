# Sicherheit und Geltungsbereich

Dieses Repository beschreibt ein Lernprojekt, keine freigegebene Produktionskonfiguration. Nur in einer isolierten, vertrauenswürdigen Testumgebung mit Testdaten einsetzen. Keine ungeschützte Internetfreigabe.

## Bekannte Einschränkungen (2026-12-05)
- Embedded MongoDB: ClusterIP, keine erzwungene Authentifizierung; keine Network Policies im Namespace festgestellt.
- MongoDB und OpenLDAP verwenden derzeit EmptyDir; Pod-Neuerstellung kann Datenverlust verursachen.
- AppArmor-Signalverweigerungen beobachtet; genaue Zuordnung und Abhilfe noch offen. Keine globale Abschaltung als Standardlösung.
- HTTPS und Ingress noch nicht funktionsgeprüft.
- Ressourcenknappheit und fehlende Limits bei vielen Containern.

## Veröffentlichung
Keine Secrets, Tokens, Passwörter, privaten Schlüssel, Kubeconfigs, Backups, unbereinigten Logs oder vertraulichen Supportdaten veröffentlichen. Auch Git-Historie und Dokumentmetadaten prüfen. HCL-Installationsarchive, Images und Original-Charts nicht ohne entsprechende Rechte weiterverteilen. Bei offengelegten Zugangsdaten Rotation vorsehen.

## Lernziel
Phase 3 behandelt Authentifizierung, TLS, Zertifikats- und Passwortverwaltung, RBAC, Network Policies, Secret-Verschlüsselung und Backup-Schutz. Produktionsfreigabe erfordert eine gesonderte Bewertung.
