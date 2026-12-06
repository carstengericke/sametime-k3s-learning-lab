# Sametime 12.0.4 auf Rocky Linux 9 installieren

Dieser Ablauf beginnt auf einem frischen Rocky-Linux-9-System mit x86_64. Du installierst K3s, Helm und Sametime Chat-only Single Node. Du brauchst Root-Zugriff, ausgehenden Internetzugang, einen Lab-FQDN und das autorisiert bezogene HCL-Paket `Sametime_12.0.4.zip`. Die Befehle gelten für einen Rocky-Host oder eine Rocky-VM. Der K3s-Node verwendet die Standardnetze `10.42.0.0/16` und `10.43.0.0/16`. Verwende einen eigenen Testhost ohne Netzüberlappung und mit SELinux im Modus `Enforcing`.

## 1. Skripte auf Rocky bereitstellen

**Variante SSH.** Im Repository auf deinem Rechner ausführen. Falls `ROCKY_ADRESSE` noch nicht gesetzt ist, fragt der Block nach der IPv4 oder dem Hostnamen. Prüfe den Hostschlüssel vor der ersten Bestätigung über die Konsole des Rocky-Systems.

```bash
if [ -z "${ROCKY_ADRESSE:-}" ]; then
  printf 'Rocky-Adresse: '
  IFS= read -r ROCKY_ADRESSE
fi
ROCKY_SSH="root@$ROCKY_ADRESSE"

ssh "$ROCKY_SSH" 'install -d -m 0700 /root/sametime-setup' &&
scp scripts/installation/{rocky9-k3s-prerequisites,setup-sametime,sametime-policy-selinux-renderer}.sh \
  config/kubernetes/sametime-files-pvc.yaml "$ROCKY_SSH:/root/sametime-setup/" &&
ssh "$ROCKY_SSH"
```

**Variante lokale Konsole.** Wenn das Repository bereits auf Rocky liegt, dort ausführen:

```bash
sudo install -d -m 0700 /root/sametime-setup &&
sudo install -m 0700 scripts/installation/{rocky9-k3s-prerequisites,setup-sametime,sametime-policy-selinux-renderer}.sh /root/sametime-setup/ &&
sudo install -m 0600 config/kubernetes/sametime-files-pvc.yaml /root/sametime-setup/ &&
sudo -i
```

## 2. K3s und Helm installieren

**Auf Rocky als root:**

```bash
cd /root/sametime-setup
getenforce
bash ./rocky9-k3s-prerequisites.sh install 'v1.37.2+k3s1'
```

`getenforce` soll `Enforcing` ausgeben. Das Skript installiert K3s mit SELinux-Unterstützung und Helm 3.22.1 mit SHA256-Prüfung. Warte auf `Ready` beim Node, erfolgreiches CoreDNS-Rollout und die Helm-Versionsausgabe. Traefik kann zu diesem Zeitpunkt noch starten.

## 3. Namespace, Files-PVC und TLS vorbereiten

**Auf Rocky als root.** Ersetze den Lab-FQDN und verwende denselben Namen beim HCL-Dialog und im Browser.

```bash
cd /root/sametime-setup
LAB_FQDN='sametime.lab.example'

bash ./setup-sametime.sh prepare-cluster "$LAB_FQDN" ./sametime-files-pvc.yaml &&
bash ./setup-sametime.sh init
```

Der Befehl erzeugt bei Bedarf den Namespace `sametime`, den Files-PVC und das selbstsignierte `tls-secret`. Der Files-PVC kann bis zur ersten Verwendung `Pending` bleiben.

Lege das bereits bezogene ZIP unter `/opt/hcl/sametime/Sametime_12.0.4.zip` ab. Wenn du direkt auf Rocky herunterlädst, wechsle vorher mit `cd /opt/hcl/sametime` ins Zielverzeichnis. Liegt das ZIP auf deinem Rechner, kannst du es nach Schritt 3 aus einer **lokalen** Shell übertragen:

```bash
scp /pfad/zum/Sametime_12.0.4.zip "$ROCKY_SSH:/opt/hcl/sametime/"
```

## 4. Sametime vorbereiten und Images importieren

**Auf Rocky als root:**

```bash
cd /root/sametime-setup
bash ./setup-sametime.sh unpack Sametime_12.0.4.zip &&
bash ./setup-sametime.sh prepare &&
bash ./setup-sametime.sh import-images
```

Im HCL-Dialog den FQDN aus Schritt 3 eingeben. MongoDB und OpenLDAP eingebettet aktivieren, LTPA deaktiviert lassen und eine Lab-Admin-E-Mail angeben. Das JWT-Feld leer lassen, damit ein neues Secret erzeugt wird. Beide Traefik-Abfragen mit `N` beantworten. So verwendet Sametime den Traefik von K3s und die Ingress-Klasse `traefik`. Erzeugte Values, Secret-Dateien und signierte Downloadlinks bleiben privat.

## 5. Mit SELinux-Post-Renderer installieren

**Auf Rocky als root.** Wähle auf dem Node ein dediziertes SELinux-Kategorienpaar für die beiden Pods, die den Policy-PVC teilen. Verwende das Beispiel nur, wenn dieses Paar für das Lab vorgesehen und nicht anderweitig belegt ist. Halte den gewählten Level für Upgrades in deiner lokalen Lab-Konfiguration fest.

```bash
cd /root/sametime-setup
export SAMETIME_POLICY_SELINUX_LEVEL='s0:c123,c456'
bash ./setup-sametime.sh render
```

Prüfe in der ausgegebenen lokalen Manifestdatei, dass `admin` und `community` denselben SELinux-Level auf Pod-Ebene erhalten und beide Sametime-Ingresses `traefik` verwenden. Führe erst danach **in derselben Shell** aus:

```bash
bash ./setup-sametime.sh install
```

Der Post-Renderer wurde bei einer Neuinstallation mit SELinux `Enforcing` bis zum Weblogin geprüft. Wiederhole die folgenden Kontrollen auf deinem System. Siehe [TN-2026-020](../../technotes/TN-2026-020-selinux-and-sametime-policy-pvc.md).

## 6. Rollout und Weblogin prüfen

**Auf Rocky als root:**

```bash
k3s kubectl -n kube-system get deployment traefik
k3s kubectl get ingressclass traefik
k3s kubectl -n sametime get pods,pvc,ingress
```

Traefik soll `1/1` melden. Warte auf gebundene PVCs und bereite Sametime-Pods. Prüfe anschließend Policy-Zugriff und LDAP-Auflösung im Community-Pod:

```bash
k3s kubectl -n sametime rollout status deploy/community --timeout=300s &&
k3s kubectl -n sametime exec deploy/community -c community -- sh -ec '
  test -r /local/notesdata/policy/policies.user.xml
  test -r /local/notesdata/policy/policies.server.xml
  getent ahostsv4 sametime-openldap
' &&
getenforce
```

**Im Browser deines Rechners:** Der Lab-FQDN muss auf den Rocky-Host zeigen und HTTPS muss vom Testclient aus erreichbar sein. Für den direkten Zugriff kannst du die Zuordnung lokal in `/etc/hosts` setzen und TCP 443 in den beteiligten Firewalls auf die Testquelle begrenzen. In einem isolierten Lab mit SSH-Zugang kannst du stattdessen einen Tunnel zum Traefik-Dienst nutzen. Prüfe das Lab-Zertifikat und melde dich mit einem LDAP-Testkonto an. Der Durchlauf ist erfolgreich, wenn der Login bei `Enforcing` ohne manuellen Deployment-Patch gelingt.
