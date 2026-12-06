# TN-2026-018 – Sametime 12.0.4 Chat-only: Installation und Startreihenfolge

Status: Neuinstallation, Weblogin und vollständige Pod-Bereitschaft am 2026-12-05 beobachtet. Zwei-Benutzer-Chat offen.

## Umgebung und Aufbau

HCL Sametime 12.0.4 Chat-only Single Node ohne Monitoring auf Rocky Linux 9.8, K3s `v1.37.2+k3s1` und Helm 3.22.1. Die VM wurde für diese Installation neu aufgebaut. Der Ablauf war eine frische Installation mit Helm Revision 1.

Das HCL-ZIP wurde außerhalb des Git-Arbeitsbaums entpackt. Nach `prepareDeployment.sh` wurden die Images aus `sametime_chatonly.tar` in K3s-containerd importiert. Das optionale Helm-Rendering identifizierte zwei extern bereitzustellende Objekte, den Files-PVC und `tls-secret`. Beide wurden vor `helm install` erstellt.

## Beobachtete Startreihenfolge

1. Helm meldete `deployed`. Bei der Zusammenführung der Values erschienen Warnungen für `resources` bei Community, Files und Scanner. Das Chart weist bei Single Node auf solche Warnungen hin. Die Ausgabe belegt keine tatsächlich wirksamen CPU- oder RAM-Werte.
2. Etwa 30 Sekunden nach der Installation waren alle sechs PVCs `Bound`, darunter Daten- und Log-PVC für MongoDB. Mehrere Dienste waren noch in der Initialisierung.
3. Während MongoDB seine Container startete, meldeten mehrere Sametime-Init-Container `await-mongo` Fehler und wurden erneut gestartet. Die MongoDB-Events zeigten Image-Downloads und vorübergehend fehlgeschlagene Readiness-Probes.
4. Im Snapshot nach gut drei Minuten meldete MongoDB `2/2 Ready`. Auth, Proxy, Web und Files waren bereit. Community stand zunächst auf `1/2` und erreichte im späteren Snapshot nach rund 4 Minuten 46 Sekunden `2/2`.
5. MUX stand nach rund 4 Minuten 46 Sekunden bei `0/1` mit drei Neustarts. Ein Testbenutzer konnte sich anschließend am Webclient anmelden.
6. Im Abschluss-Snapshot nach rund 28 Minuten waren alle 15 Pods bereit. MUX stand auf `1/1 Running` mit insgesamt drei Neustarts, der letzte lag rund 23 Minuten zurück. Der genaue Übergang von MUX zu `Ready` wurde nicht erfasst.

## Validierung und Grenzen

Für Startdiagnosen zuerst Pod-Status, PVCs und Events prüfen. In diesem Lauf erholten sich die auf MongoDB wartenden Dienste ohne manuelle Neustarts. Die gebundenen MongoDB-PVCs belegen die Bereitstellung der Volumes. Persistenz nach Pod-Neuerstellung und tatsächlicher Restore sind noch offen. Weitere offene Punkte sind die Ursache der frühen MUX-Neustarts, der Zwei-Benutzer-Chat und die effektiven Ressourcenwerte. Siehe [Rocky-Anleitung](../docs/installation/sametime-12.0.4-rocky9.md) und [HTTPS-Validierung](TN-2026-019-external-https-access-to-the-training-lab.md).

Beim Wiederholungsaufbau waren alle Pods bereit, obwohl der Weblogin zunächst scheiterte. Erst nach der gezielten SELinux-Anpassung für den Policy-PVC gelang die Anmeldung. Siehe [TN-2026-020](TN-2026-020-selinux-and-sametime-policy-pvc.md).
