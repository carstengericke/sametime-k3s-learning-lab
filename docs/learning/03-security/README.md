# 03 – Security and Hardening

Voraussetzung: funktionierende Installation und getestete Datensicherung.

Lerninhalte: Secrets, Base64 versus Verschlüsselung, Encryption at Rest, Passwortrotation, MongoDB-Authentifizierung, LDAPS, TLS, CA, cert-manager, Zertifikats- und Schlüsselsicherung, Network Policies, RBAC, Service Accounts, Security Contexts, AppArmor, SELinux, Capabilities, Image-Sicherheit und Backup-Schutz.

Übung: Maßnahmen einzeln einführen und Auswirkungen auf Sametime prüfen. Validierung durch positive und negative Zugriffstests sowie dokumentierte Recovery-Verfahren. Siehe SECURITY.md im Repository-Wurzelverzeichnis.

## AppArmor
- [Grundlagen und Troubleshooting](apparmor-fundamentals-and-troubleshooting.md)

## SELinux

- [Grundlagen und Fehlersuche](selinux-fundamentals-and-troubleshooting.md)
- [Praxisfall: gemeinsamer Sametime-Policy-PVC](../../../technotes/TN-2026-020-selinux-and-sametime-policy-pvc.md)
