# SELinux – Grundlagen und Fehlersuche

## Wozu dient SELinux?

SELinux steht für Security-Enhanced Linux. Es ist eine zusätzliche Zugriffskontrolle im Linux-Kernel, die den Schaden begrenzen kann, wenn ein Prozess kompromittiert wird. Die normalen Dateirechte prüfen Benutzer, Gruppe und Modus. SELinux prüft darüber hinaus anhand einer zentralen Richtlinie, ob der Sicherheitskontext eines Prozesses auf den Kontext einer Datei oder eines anderen Objekts zugreifen darf.

Ein SELinux-Kontext enthält unter anderem einen Typ und einen Level. Bei Containern können Kategorien wie `c100,c200` im Level zwei Container voneinander abgrenzen. Ein Prozess kann deshalb auf einem Datenträger `Permission denied` erhalten, obwohl seine UID und die sichtbaren Dateirechte passen. Das wird wichtig, sobald mehrere Pods dasselbe Volume verwenden.

## Betriebsarten

- **Enforcing:** SELinux setzt die Regeln durch und protokolliert relevante Verweigerungen.
- **Permissive:** SELinux bleibt geladen und protokolliert, welche Zugriffe es normalerweise abweisen würde. Es blockiert diese Zugriffe in diesem Modus nicht.
- **Disabled:** Die Richtlinie ist deaktiviert, und neue Dateien erhalten keine SELinux-Labels. Für einen kurzen Vergleich eignet sich `Permissive`.

Der Modus des Hosts und die Container-Integration von K3s sind zwei getrennte Einstellungen. In unserem Rocky-Lab lief der Host im Modus `Enforcing`; K3s wurde mit `--selinux` installiert. [SELinux unter RHEL 9](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/9/html/using_selinux/changing-selinux-states-and-modes_using-selinux) · [K3s SELinux-Unterstützung](https://docs.k3s.io/advanced#selinux-support)

## Lesende Diagnose im Sametime-Lab

```bash
getenforce
k3s kubectl -n sametime exec deploy/community -c community -- sh -c '
  cat /proc/self/attr/current
  ls -Zd /local/notesdata/policy /etc/resolv.conf
  test -r /local/notesdata/policy/policies.user.xml && printf "%s\n" "Policy lesbar"
  test -r /etc/resolv.conf && printf "%s\n" "DNS-Konfiguration lesbar"
'
```

Vergleiche bei einem gemeinsam genutzten Volume den Prozesskontext beider Pods mit dem Dateikontext. Prüfe danach sowohl die Anwendungsdateien als auch DNS und den tatsächlichen Weblogin. Falls Audit-Daten verfügbar sind, suche im passenden Zeitfenster nach AVC-Verweigerungen. Ein fehlender Audit-Treffer schließt eine Zugriffsblockade nicht aus. Der bestätigte Praxisfall steht in [TN-2026-020](../../../technotes/TN-2026-020-selinux-and-sametime-policy-pvc.md).

## Kontrollierter Vergleich für Einsteiger

Nur auf einer dedizierten, vom Netz isolierten Test-VM mit Testdaten. Vor dem Versuch den Ausgangsmodus erfassen. Sofern SELinux bereits aktiv ist, kann `sudo setenforce 0` die Durchsetzung vorübergehend aussetzen. Einen definierten Test durchführen, die Audit-Ereignisse prüfen und anschließend mit `sudo setenforce 1` in den Ausgangsmodus `Enforcing` zurückkehren. Mit `getenforce` bestätigen und den Test wiederholen.

Beim Vergleich jeweils eine Einstellung ändern. Für AppArmor unter Ubuntu das betroffene Profil gezielt in `Complain` versetzen und danach wieder auf `Enforce` stellen. Kontrolliere nach jedem Wechsel Startup, LDAP, Weblogin und die Nutzung freigegebener Volumes. Bevor die VM wieder erreichbar gemacht wird, muss die vorgesehene Durchsetzung aktiv sein. [AppArmor-Grundlagen](apparmor-fundamentals-and-troubleshooting.md)
