# TN-2026-009 – AppArmor Signal Denied

<!-- apparmor-learning-detail -->
## Fallanalyse und Validierungsplan
Stand: 2026-12-05. Ubuntu/K3s Learning Lab, Sametime 12.0.3. MongoDB-Init: kill -15 verweigert, Initialisierung blieb hängen; administrativer MongoDB-Shutdown ermöglichte den Start. OpenLDAP 2.6.10: zwei kill-Fehler, Exit 1; Neustart im selben Pod nutzte vorhandene EmptyDir-Daten. Beide LDAP-Testbenutzer konnten sich anschließend direkt authentifizieren.

OpenLDAP-Audit um 11:06:58 UTC: zweimal DENIED, operation=signal, comm=setup.sh, signal=term, requested_mask=send, denied_mask=send, profile=cri-containerd.apparmor.d, peer=cri-containerd.apparmor.d//&unconfined. Zeit und Anzahl passen zu den Container-Logs. MongoDB: ähnliche Meldungen, aber direkte PID-Korrelation offen. Kein Nachweis eines spezifischen K3s-, Ubuntu- oder HCL-Defekts.

### Offene Untersuchung (BL-008)
Effektive Profile, Profil-Stacking, Runtime-Versionen und Signalregeln erfassen. Reproduktion getrennt vom laufenden Lab; unterstützte Runtime-Kombinationen und Updates prüfen. Gezielte Abhilfe erst nach Ursachenklärung. Erfolgsmaßstab: saubere Initialisierung ohne Signal-DENIED bei weiterhin aktiver Sicherheitskontrolle. Kein erneuter Start der bestehenden EmptyDir-Datenbanken für diesen Test.

[Schulungsmodul](../docs/learning/03-security/apparmor-fundamentals-and-troubleshooting.md)

## Ergänzende Bestandsaufnahme (2026-12-05)

242 geladene Profile, davon 163 Enforce, 3 Complain und 76 Unconfined. 100 Prozesse im Enforce-Modus. CoreDNS, Traefik, MongoDB, OpenLDAP und Sametime-Prozesse zeigen das gestapelte Profil `cri-containerd.apparmor.d//&unconfined`. OpenLDAP hat keinen expliziten Container-SecurityContext; der Pod-SecurityContext ist leer.

Weitere Audit-DENIED: killall (ptrace/read), mongodump und mongorestore (signal/urg). Backup und Restore-Dry-Run waren trotzdem erfolgreich; ein echter Restore wurde nicht getestet. Go-Preemption als Erklärung für SIGURG ist plausibel, aber nicht bestätigt. Keine nachgewiesene Verbindung zum UserInfo-Fehler.
