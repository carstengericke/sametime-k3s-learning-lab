# TN-2026-020 – SELinux und der gemeinsame Sametime-Policy-PVC

Status: Neuinstallation mit Helm-Post-Renderer und Weblogin am 2026-12-06 im Rocky-Lab mit SELinux `Enforcing` bestätigt. Upgrade-Test offen.

## Umgebung

Sametime 12.0.4 Chat-only Single Node auf Rocky Linux 9.8 und K3s `v1.37.2+k3s1` mit SELinux-Integration. Admin und Community verwenden denselben `sametime-policy-pvc` und denselben Volume-Unterpfad `policy`.

## Symptom und Befund

Nach dem Wiederholungsaufbau scheiterte die Webanmeldung mit HTTP 401. Der LDAP-Benutzer existierte und sein direkter Bind funktionierte. Im Proxy folgte auf `isLoggedIn:true` ein `policyQueryFailed` mit `ST_SERVICE_NONAVAIL`. Admin konnte die Policy-Dateien lesen. Community erhielt auf diesem Volume `Permission denied`, obwohl beide Prozesse mit UID 1000 liefen.

Der Prozesskontext von Admin und der Dateikontext auf dem Volume hatten dieselben SELinux-Kategorien. Community verwendete andere Kategorien. Nachdem der Level zunächst nur am Community-Container angepasst wurde, waren die Policy-Dateien lesbar. Die vom Pod bereitgestellten Dateien `/etc/resolv.conf` und `/etc/hosts` behielten jedoch die Kategorien des Pods. Community konnte sie nicht lesen. OpenLDAP war per IP auf TCP 1389 erreichbar, die Auflösung seines Service-Namens schlug fehl. Der Proxy meldete daraufhin `ST_ERROR_LDAP_NOT_REACHABLE`.

## Im Lab getestete Korrektur

Den aktuell am Policy-Volume und Admin-Prozess verifizierten SELinux-Level auf Ebene der **Pod-Vorlage des Community-Deployments** setzen. Den vorübergehenden Override am einzelnen Community-Container in derselben Änderung entfernen, damit der Container den Level vom Pod erbt. Die relevante Stelle ist `spec.template.spec.securityContext.seLinuxOptions.level`. Die beobachteten Kategorien sind laufzeitspezifisch und dürfen nicht als feste Werte in andere Installationen übernommen werden.

Der Live-Patch betraf ausschließlich das Community-Deployment. Nach dem Rollout konnte Community die beiden Policy-Dateien sowie `/etc/resolv.conf` und `/etc/hosts` lesen. DNS-Auflösung und TCP-Verbindung zum LDAP-Service funktionierten, und die anschließende Webanmeldung gelang. Der Host blieb in `Enforcing`.

## Wiederholbarer Aufbau und Grenzen

Das gepackte Chart stellt in den beiden Pod-Vorlagen keine Values-Anbindung für `seLinuxOptions` bereit. Der [Helm-Post-Renderer](../scripts/installation/sametime-policy-selinux-renderer.sh) setzt einen bewusst vergebenen gemeinsamen Level in Admin und Community. Im Render-Test des Originalcharts behielten beide Deployments ihr vorhandenes `fsGroup`. Die übrigen 70 vom Renderer empfangenen Manifeste wurden unverändert durchgereicht. Ein erneuter Admin-Start kann beim bisherigen Live-Patch mit dynamischer Labelvergabe die Übereinstimmung ändern.

Beim Neuaufbau nach der [Rocky-Anleitung](../docs/installation/sametime-12.0.4-rocky9.md) wurde der Renderer bereits bei `helm install` verwendet. Alle sechs PVCs wurden gebunden. Im Snapshot nach rund vier Minuten waren alle 15 Pods bereit, MUX nach zwei frühen Neustarts. Community konnte beide Policy-Dateien lesen und den LDAP-Service auflösen. Zwei LDAP-Testbenutzer konnten sich anmelden. SELinux blieb im Modus `Enforcing`; ein manueller Patch war bei diesem Aufbau nicht nötig. Helm-Upgrade und Zwei-Benutzer-Chat stehen noch aus.

Nach Änderungen zuerst Policy-Zugriff und DNS aus Community prüfen, dann den direkten LDAP-Bind und den Weblogin. Der Zwei-Benutzer-Chat bleibt ein zusätzlicher Test. Siehe [SELinux-Grundlagen](../docs/learning/03-security/selinux-fundamentals-and-troubleshooting.md) und [Kubernetes Security Context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/#assign-selinux-labels-to-a-container).

Die Herstellerfragen zu Chart-Values, gemeinsamem Storage und einer aussagekräftigeren Fehlerdiagnose stehen im [HCL-Entwurf CASE-2026-004](../cases/hcl/CASE-2026-004-selinux-shared-policy-pvc/case.md).
