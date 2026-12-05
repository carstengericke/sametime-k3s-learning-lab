# 02 – Persistence and Data Management

Voraussetzung: funktionierende Basisinstallation.

Lerninhalte: EmptyDir, PV, PVC, StorageClass, dynamische Provisionierung, Delete/Retain, MongoDB Replica Sets, LDAP-Persistenz, Backup und Restore.

Übung: Daten sichern, Wiederherstellung testen, MongoDB auf persistenten Storage migrieren und Pod-Neuerstellung prüfen. Die vorbereiteten Manifeste unter config/kubernetes und config/helm sind noch keine abgeschlossene Migration.

Validierung: Testdaten bleiben erhalten; Wiederherstellung ist praktisch nachgewiesen. Backup-Automatisierung anschließend ergänzen.

Der bisherige erzwungene K3s-Neustart ist kein Persistenznachweis. Risiken und die getrennt zu testenden Szenarien beschreibt [TN-2026-015](../../../technotes/TN-2026-015-k3s-restart-and-ephemeral-storage-risks.md).
