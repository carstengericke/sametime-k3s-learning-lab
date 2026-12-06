# TN-2026-015 – K3s Restart and Ephemeral Storage Risks

Status: Konfigurationsrisiko bestätigt; Datenverlust und Recovery nicht praktisch validiert

## Umgebung

Sametime 12.0.3 auf einem K3s-Single-Node-Lab. MongoDB und OpenLDAP verwenden derzeit `emptyDir`. Für MongoDB sind eine Retain-StorageClass, ein 30-GiB-PVC und ein Helm-Override vorbereitet, aber die Migration wurde nicht durchgeführt.

## Beobachtung

Am 2026-12-05 wurde K3s mit `k3s-killall.sh` erzwungen beendet und anschließend gestartet. Das war weder ein geordneter Sametime-/K3s-Shutdown noch ein Host-Reboot. Der Test untersuchte den Startablauf und temporäre Login-Fehler, nicht die Datenpersistenz.

## Risiko

`emptyDir` ist an die Lebensdauer des jeweiligen Pods gebunden. Ein Neustart von K3s allein ist deshalb nicht mit Pod-Neuerstellung gleichzusetzen und beweist weder Persistenz noch Datenverlust. Pod-Neuerstellung, Neuplanung oder bestimmte Upgrade-/Rollback-Abläufe können die flüchtigen MongoDB- und LDAP-Daten verlieren.

Der vorbereitete MongoDB-PVC fordert 30 GiB aus `local-path-retain` an. Wegen `WaitForFirstConsumer` bleibt er bis zur Nutzung durch einen passenden Pod Pending. Das vorhandene Helm-Override verweist auf diesen Claim, ist aber noch nicht angewendet. Ein Backup-Dry-Run wurde durchgeführt; ein tatsächlicher Restore und die MongoDB-Migration sind offen. Für LDAP ist noch keine Persistenzlösung validiert.

## Sichere Testfolge

Vor destruktiven Persistenztests sind Testdaten, ein tatsächlich wiederherstellbares Backup, Prüfkriterien und ein Rollback-Plan erforderlich. Danach getrennt testen:

1. Dienst- beziehungsweise K3s-Neustart ohne Pod-Neuerstellung.
2. Kontrollierte Pod-Neuerstellung.
3. Host-Reboot.
4. MongoDB-Migration auf PVC und Restore.
5. LDAP-Persistenz und Restore.

## Validierung und Einschränkungen

Der erzwungene Neustart liefert keinen Persistenznachweis. Ein Host-Reboot wurde in diesem Zusammenhang nicht als Persistenztest dokumentiert. Die Retain-Policy schützt ein bereitgestelltes Volume nicht automatisch vor Anwendungsfehlern, Knotenverlust oder fehlendem Backup. Bis Restore und Migration praktisch nachgewiesen sind, bleiben MongoDB- und LDAP-Daten im Lab als gefährdet einzustufen.

## Nachtrag – Rocky-Lab mit 12.0.4

Die frische Installation auf Rocky mit Sametime 12.0.4 zeigte gebundene Daten- und Log-PVCs für MongoDB. Eine Migration aus dem alten Ubuntu-Lab fand dabei nicht statt. Persistenz nach Pod-Neuerstellung und Restore bleiben offen. Siehe [TN-2026-018](TN-2026-018-sametime-12.0.4-chat-only-installation-and-startup.md).
