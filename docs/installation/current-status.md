# Installationsstand

## Rocky-Linux-9-Lab mit Sametime 12.0.4 · 2026-12-06

Beim Neuaufbau unter SELinux Enforcing waren alle 15 Pods Ready und sechs PVCs Bound. Community konnte beide Policy-Dateien lesen und OpenLDAP per DNS auflösen. Beide Testkonten meldeten sich einzeln über den Webclient an. Offen sind der Zwei-Benutzer-Chat, ein Helm-Upgrade mit Post-Renderer und ein Restore-Test. Siehe [Rocky-Tutorial](sametime-12.0.4-rocky9.md) und [SELinux-Technote](../../technotes/TN-2026-020-selinux-and-sametime-policy-pvc.md).

## Ubuntu-Lab mit Sametime 12.0.3 · 2026-12-05

- K3s und Helm funktionsfähig; Sametime-Chart installiert.
- 16 HCL-Images lokal in containerd importiert; kein verifiziertes HCL-Standardverfahren.
- MongoDB-Init hing nach erfolgreicher Initialisierung bei kill/wait. Native MongoDB-Shutdown-Anweisung ermöglichte den Start. AppArmor-Signaldenials beobachtet, genaue Korrelation offen.
- Files-PVC manuell erstellt; Files und Scanner 2/2 Ready.
- 10 von 11 Deployments zuletzt Ready; OpenLDAP ImagePullBackOff (hartkodiertes bitnami/openldap:latest).
- MongoDB-Backup erstellt, gzip/SHA256/Dry Run geprüft; tatsächlicher Restore noch offen.
- Retain-StorageClass und MongoDB-PVC vorbereitet (06b5fb3); PVC Pending bis Consumer.
- Helm-Overlay für MongoDB-Persistenz gerendert und versioniert (a705699), nicht angewendet. MongoDB weiterhin EmptyDir.
- Traefik-Integration und HTTPS geprüft. Ein späterer Login lieferte HTTP 200; Zwei-Benutzer-Chat und reproduzierbare Login-Bereitschaft bleiben offen.
- Scanner zuletzt 988 MiB RAM; Host zuletzt 1,3 GiB verfügbar und 2 GiB Swap belegt. Momentaufnahme, keine Lastmessung.

## Nächster Schritt
Community-Startursache und Ende-zu-Ende-Readiness untersuchen, danach Zwei-Benutzer-Chat testen. MongoDB-Migration bleibt bewusst auf Phase 2 verschoben. Kein unvorbereitetes Helm Upgrade: MongoDB-Daten können bei Pod-Neuerstellung verloren gehen.

<!-- openldap-validation-2026-12-05 -->
## OpenLDAP – Fortschritt 2026-12-05
Alle elf Deployments Running; LDAP-Administrator-Bind und Suche erfolgreich. Zwei Testbenutzer vorhanden. Benutzer-Bind, Traefik, HTTPS und Chat-Test offen. Ein Initialisierungsneustart mit Signalfehler wird untersucht. MongoDB- und LDAP-Persistenz bleiben Phase 2.

## Konsolidierter Stand 2026-12-05

Alle elf Deployments Running; beide LDAP-Binds, HTTPS und Community-Login erfolgreich. Webclient-Anmeldung scheitert bei UserInfo. Policies als unbestätigte Hypothese im Backlog. MongoDB/LDAP weiterhin EmptyDir. Kein Produktionsbetrieb.

## Pre-Cloud-Baseline v0.1.2

Ein späterer Starttest zeigte zunächst HTTP 401, während der Proxy noch nicht mit Community verbunden war, und anschließend HTTP 200. Die Ursache des verzögerten Community-Starts ist offen; LDAP-Gruppen, Policies und Caches sind nicht nachgewiesen. Siehe [EXP-2026-001](../../experiments/EXP-2026-001-sametime-startup-and-login-readiness.md).

Der Test verwendete `k3s-killall.sh` und war weder geordneter Shutdown noch Host-Reboot oder Persistenztest. MongoDB und LDAP bleiben auf `emptyDir`; tatsächlicher Restore, MongoDB-Migration und LDAP-Persistenz sind offen. Die geplante Cloud-Entwicklungsumgebung wurde noch nicht bereitgestellt.
