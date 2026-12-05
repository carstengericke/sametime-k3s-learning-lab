# Installationsstand

Stand: 2026-12-05

- K3s und Helm funktionsfähig; Sametime-Chart installiert.
- 16 HCL-Images lokal in containerd importiert; kein verifiziertes HCL-Standardverfahren.
- MongoDB-Init hing nach erfolgreicher Initialisierung bei kill/wait. Native MongoDB-Shutdown-Anweisung ermöglichte den Start. AppArmor-Signaldenials beobachtet, genaue Korrelation offen.
- Files-PVC manuell erstellt; Files und Scanner 2/2 Ready.
- 10 von 11 Deployments zuletzt Ready; OpenLDAP ImagePullBackOff (hartkodiertes bitnami/openldap:latest).
- MongoDB-Backup erstellt, gzip/SHA256/Dry Run geprüft; tatsächlicher Restore noch offen.
- Retain-StorageClass und MongoDB-PVC vorbereitet (06b5fb3); PVC Pending bis Consumer.
- Helm-Overlay für MongoDB-Persistenz gerendert und versioniert (a705699), nicht angewendet. MongoDB weiterhin EmptyDir.
- Traefik-Integration, HTTPS, Anmeldung und Chat noch offen.
- Scanner zuletzt 988 MiB RAM; Host zuletzt 1,3 GiB verfügbar und 2 GiB Swap belegt. Momentaufnahme, keine Lastmessung.

## Nächster Schritt
OpenLDAP starten, danach Ingress und HTTPS konfigurieren und Chat testen. MongoDB-Migration bewusst auf Phase 2 verschoben. Kein unvorbereitetes Helm Upgrade: MongoDB-Daten können bei Pod-Neuerstellung verloren gehen.

<!-- openldap-validation-2026-12-05 -->
## OpenLDAP – Fortschritt 2026-12-05
Alle elf Deployments Running; LDAP-Administrator-Bind und Suche erfolgreich. Zwei Testbenutzer vorhanden. Benutzer-Bind, Traefik, HTTPS und Chat-Test offen. Ein Initialisierungsneustart mit Signalfehler wird untersucht. MongoDB- und LDAP-Persistenz bleiben Phase 2.

## Konsolidierter Stand 2026-12-05

Alle elf Deployments Running; beide LDAP-Binds, HTTPS und Community-Login erfolgreich. Webclient-Anmeldung scheitert bei UserInfo. Policies als unbestätigte Hypothese im Backlog. MongoDB/LDAP weiterhin EmptyDir. Kein Produktionsbetrieb.
