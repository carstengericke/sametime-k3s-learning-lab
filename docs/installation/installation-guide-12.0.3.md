# Installationsprotokoll: Sametime 12.0.3 auf K3s

Stand 2026-12-05. Getesteter Lab-Ablauf, keine vollständige Neuinstallationsanleitung und keine Produktionsfreigabe.

## Erstinbetriebnahme und Linux-Sicherheitsprofile

Für die erste Installation steht ein reproduzierbarer Lab-Stand im Vordergrund. AppArmor unter Ubuntu und SELinux unter Rocky Linux sind zusätzliche Zugriffskontrollen. Bei einem Fehler lohnt es sich, die betroffene Schutzschicht einzeln zu untersuchen.

### Quick Start auf einer isolierten Test-VM

Für einen befristeten Einsteiger-Vergleich kann die Durchsetzung des betroffenen Schutzmechanismus vorübergehend ausgesetzt werden. Unter Ubuntu nach Möglichkeit nur das betroffene AppArmor-Profil in `Complain` versetzen. Unter Rocky Linux dafür SELinux in `Permissive` verwenden. Die jeweiligen Schutzmechanismen bleiben geladen und liefern Hinweise für die Diagnose. Diesen Lernpfad nur mit Testdaten und ohne eingehende Freigaben verwenden. Der vollständige Quick-Start-Pfad wurde noch nicht separat validiert.

Nach einem erfolgreichen Grundtest die Durchsetzung wieder aktivieren und jeweils eine Einstellung ändern. Start der Datenbanken, Pod-Neuerstellung, LDAP und Weblogin erneut prüfen. Bei Blockierungen Audit-Hinweise und tatsächliche Dateizugriffe vergleichen. Externen Zugriff erst mit den vorgesehenen Schutzmaßnahmen testen.

### Lab mit aktiver Durchsetzung

Der Ubuntu-Laptop lief mit AppArmor. Auf Rocky Linux 9 wurde der Weblogin mit SELinux im Modus `Enforcing` bestätigt, nachdem der gemeinsame Policy-PVC und der Community-Pod passende SELinux-Level verwendeten.

- [AppArmor – Grundlagen und Troubleshooting](../learning/03-security/apparmor-fundamentals-and-troubleshooting.md)
- [SELinux – Grundlagen und Fehlersuche](../learning/03-security/selinux-fundamentals-and-troubleshooting.md)
- [TN-2026-009 – AppArmor Signal Denied](../../technotes/TN-2026-009-apparmor-container-signal-denied.md)
- [TN-2026-020 – SELinux und der gemeinsame Sametime-Policy-PVC](../../technotes/TN-2026-020-selinux-and-sametime-policy-pvc.md)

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
