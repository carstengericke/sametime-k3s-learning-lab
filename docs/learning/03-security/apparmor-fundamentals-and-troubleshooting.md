# AppArmor – Grundlagen und Troubleshooting

## Lernziele
AppArmor von DAC, Capabilities, Seccomp und RBAC unterscheiden; Audit-Meldungen lesen; eine Blockierung reproduzierbar eingrenzen und eine möglichst eng begrenzte Abhilfe bewerten.

## Grundlagen
AppArmor ist ein Linux Security Module für Mandatory Access Control. Profile begrenzen Aktionen von Prozessen zusätzlich zu klassischen Benutzer- und Dateirechten. Auch root ist nicht automatisch ausgenommen. Container teilen den Host-Kernel. K3s verwendet containerd und runc; die effektiven Profile hängen von Host, Runtime und Pod-Konfiguration ab.

- Enforce: Profilregeln werden durchgesetzt.
- Complain: fehlende Erlaubnisse werden typischerweise protokolliert statt blockiert; explizite deny-Regeln können weiterhin wirken.
- Unconfined: keine Einschränkung durch das betreffende AppArmor-Profil; andere Sicherheitsmechanismen bleiben bestehen. Bei gestapelten Profilen kann ein weiteres Profil weiterhin einschränken.

DAC regelt Benutzer-/Gruppenrechte, Capabilities teilen privilegierte Rechte auf, Seccomp filtert Systemaufrufe, RBAC regelt Kubernetes-API-Zugriffe. AppArmor ersetzt keines davon.

## Übung 1: Nur lesende Bestandsaufnahme
```bash
sudo aa-status
cat /sys/module/apparmor/parameters/enabled
uname -r
sudo k3s --version
sudo k3s ctr version
kubectl get pod -n sametime -o wide
kubectl get deployment sametime-openldap -n sametime -o jsonpath='{.spec.template.spec.securityContext}{"\n"}{.spec.template.spec.containers[*].securityContext}{"\n"}'
kubectl exec -n sametime deployment/sametime-openldap -- cat /proc/1/attr/current
```
Fehlende explizite Pod-Einstellungen bedeuten nicht, dass kein Runtime-Profil aktiv ist. PID 1 ist nur ein Beispielprozess, nicht zwingend der Prozess, der den Fehler ausgelöst hat.

## Übung 2: Fehler zeitlich korrelieren
```bash
kubectl logs -n sametime deployment/sametime-openldap --previous --timestamps
sudo journalctl -k --utc --since '2026-12-05 11:06:50 UTC' --until '2026-12-05 11:07:10 UTC' --no-pager | grep -E 'apparmor="DENIED"|operation="change_onexec"'
```
Historische Logs können durch Rotation fehlen. Host-PID und Container-PID sind nicht zwingend gleich. Keine Secrets oder Session-IDs veröffentlichen.

Beispiel aus dem Lab: operation=signal, comm=setup.sh, requested_mask=send, denied_mask=send, signal=term, profile=cri-containerd.apparmor.d, peer=cri-containerd.apparmor.d//&unconfined. Das sendende Profil verweigert SIGTERM an den angegebenen Peer. Die Schreibweise //& weist auf Profil-Stacking hin; sie bedeutet nicht, dass der Empfänger insgesamt unbeschränkt ist.

## Übung 3: Kontrollierter Vergleich (Phase 3, noch nicht ausgeführt)
Nur in einer separaten Testumgebung ohne produktive Daten. Ein kleines Testprogramm startet einen Kindprozess und beendet ihn mit SIGTERM. Zuerst mit RuntimeDefault testen, dann bei Bedarf mit einem gezielt ausgewählten Testprofil vergleichen. Kubernetes unterstützt securityContext.appArmorProfile.type mit RuntimeDefault, Localhost und Unconfined. Localhost benötigt ein bereits auf dem Node geladenes Profil; Unconfined kann durch Admission-Regeln untersagt sein. Ein erfolgreicher Vergleich beweist noch nicht, welche Regel korrigiert werden muss. Ein einfaches Testprogramm reproduziert möglicherweise nicht das Profil-Stacking des Originals.

## Entscheidungsbaum
1. Fehler reproduzieren und Zeit, Prozess, Aktion sowie Runtime-Version erfassen.
2. Audit-DENIED vorhanden? Wenn nein, auch DAC, Capabilities, Seccomp, Anwendung und fehlende Audit-Daten prüfen.
3. Ist die Operation fachlich erforderlich? Wenn nein, Anwendung korrigieren.
4. Bei erforderlicher Operation bekannte Runtime-/Distributionsprobleme und unterstützte Versionen prüfen.
5. Falls nötig ein eng begrenztes, überprüftes Profil in separater Umgebung testen. Keine pauschalen signal-, Datei- oder Capability-Freigaben. aa-logprof-Vorschläge einzeln prüfen; dynamische Runtime-Profile nicht blind bearbeiten.
6. Positivtest der Anwendung und Negativtest einer weiterhin verbotenen Aktion durchführen. Änderung, Rückweg und Upgrade-Verhalten dokumentieren.

## Sicherheitsgrenzen
Kein globales Abschalten von AppArmor, kein privileged als Standardlösung. Complain oder Unconfined nur als ausdrücklich genehmigter, isolierter und zeitlich begrenzter Vergleich. Keine Änderungen am laufenden Sametime-Lab in dieser Übung. Ein Pod-Rollout kann bei EmptyDir Daten verlieren.

## Weiterführende Dokumentation
- Ubuntu: https://documentation.ubuntu.com/server/how-to/security/apparmor/
- Kubernetes: https://kubernetes.io/docs/tutorials/security/apparmor/
- Praxisfall: [TN-2026-009](../../../technotes/TN-2026-009-apparmor-container-signal-denied.md)
