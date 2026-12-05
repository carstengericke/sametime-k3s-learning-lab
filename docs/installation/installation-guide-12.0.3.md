# Installationsprotokoll: Sametime 12.0.3 auf K3s

Stand 2026-12-05. Getesteter Lab-Ablauf, keine vollständige Neuinstallationsanleitung und keine Produktionsfreigabe.

## AppArmor und die Erstinbetriebnahme

Das Sametime on K3s Learning Lab verfolgt einen
schrittweisen Lernansatz:

**Make it work. Understand it. Make it secure.
Make it reliable.**

Im ersten Lernabschnitt steht die erfolgreiche
Installation und Inbetriebnahme von Sametime im
Vordergrund.

Linux-Sicherheitsmechanismen wie AppArmor können
zusätzliche Herausforderungen verursachen, die
insbesondere für Kubernetes-Einsteiger die
Fehlersuche erschweren.

### Quick Start Lab

Für eine isolierte, nicht produktive Lernumgebung
kann AppArmor vorübergehend deaktiviert werden,
um eine funktionierende Referenzinstallation
aufzubauen.

Hierfür wird eine separate Ubuntu-VM empfohlen,
da eine globale Deaktivierung auch Anwendungen
außerhalb von Kubernetes betrifft.

Dieser Installationspfad ist experimentell und
wurde noch nicht vollständig validiert.

### Security-enabled Lab

AppArmor bleibt während der Installation aktiv.
Auftretende Sicherheitsblockierungen werden
systematisch untersucht und dokumentiert.

Dieser Weg entspricht unserer bisherigen
Installation auf dem Ubuntu-Laptop.

### Anschließende Sicherheitsschulung

In Phase 3 wird AppArmor bei Bedarf wieder
aktiviert und die Installation erneut überprüft.

Dabei werden insbesondere folgende Szenarien
untersucht:

- Erstinitialisierung von MongoDB und OpenLDAP
- Neustart von Containern
- Neuerstellung von Pods
- Backup und Restore
- Helm Upgrades
- Kontrolliertes Herunterfahren

Die vorübergehende Deaktivierung von AppArmor
ist keine dauerhafte Problemlösung und keine
Empfehlung für produktive Installationen.

### Weiterführende Dokumentation

- [AppArmor – Grundlagen und Troubleshooting](../learning/03-security/apparmor-fundamentals-and-troubleshooting.md)
- [TN-2026-009 – AppArmor Signal Denied](../../technotes/TN-2026-009-apparmor-container-signal-denied.md)

## Installationsschritte

1. Ubuntu auf Laptop, K3s Single Node mit Traefik und local-path, Helm 3 installieren. Kubeconfig nur für den Benutzer lesbar halten.
2. HCL Standard-Paket lokal entpacken; Chat-only Single Node ohne Monitoring auswählen. Originaldateien nicht veröffentlichen.
3. `./prepareDeployment.sh custom-values.yaml`: Embedded MongoDB und OpenLDAP aktivieren, embedded ingress-nginx deaktivieren, Lab-FQDN und Domain setzen, LTPA deaktivieren. Secrets nicht versionieren.
4. Im Verzeichnis des Standard-Pakets: `sudo k3s ctr images import sametime_chatonly.tar`. Import in den K3s-Containerd prüfen.
5. `helm install sametime ./sametime-chat-only-single-node-12.0.3.tgz -f custom-values.yaml --namespace sametime --create-namespace`. Im tatsächlichen Versuch erfolgte der Image-Import nach der Installation.
6. MongoDB-Init hing nach erfolgreicher Initialisierung bei kill. Der administrative Shutdown per mongosh löste den Blocker; siehe CASE-2026-001. Kein Datenverzeichnis löschen.
7. Fehlenden Files-PVC über `config/kubernetes/sametime-files-pvc.yaml` bereitstellen.
8. OpenLDAP-Legacy-Image importieren bzw. pullen und Patch aus dem Repository anwenden. Beide LDAP-Binds wurden geprüft.
9. Lab-FQDN lokal auf Node-IP auflösen. Selbstsigniertes SAN-Zertifikat außerhalb des Repository erzeugen und als TLS-Secret `tls-secret` bereitstellen.
10. Beide Ingress-Ressourcen auf Traefik patchen. HTTPS und Login-Seite prüfen.
11. Community-Login erfolgreich; UserInfo-Auflösung scheitert. Vollständiger Chat-Test offen.

Kein unvorbereitetes Helm Upgrade: MongoDB und LDAP verwenden noch EmptyDir. MongoDB-PVC und Helm-Overlay sind vorbereitet, nicht aktiviert. Die genaue Reproduzierbarkeit auf einem frischen Cluster ist noch nicht validiert.
