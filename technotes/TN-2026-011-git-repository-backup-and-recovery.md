# TN-2026-011 – Git Repository Backup and Recovery

Status: Validiert für Bundle-Transfer und Repository-Prüfung

## Umgebung

Migration des Learning-Lab-Repositorys von Ubuntu auf den Administrations-Mac vor der öffentlichen Synchronisierung. Das Bundle `pre-github-sync-6ad28ea.bundle` enthält die vollständige alte Historie und ist nicht zur Veröffentlichung bestimmt.

## Ziel und Vorgehen

Vor Änderungen an Branches oder Remotes wurde ein vollständiges Git-Bundle erstellt. Nach dem Transfer von Ubuntu auf den Mac wurde seine SHA256-Prüfsumme verglichen. Anschließend wurde aus dem Bundle geklont und im Klon `git fsck` erfolgreich ausgeführt.

Das Bundle ist ein Repository-Backup, kein Backup der Sametime-Anwendungsdaten. Es darf nicht in dieses öffentliche Repository aufgenommen oder an einen öffentlichen Remote übertragen werden.

## Validierung

- SHA256-Prüfung nach dem Transfer: erfolgreich.
- Klon aus dem Bundle: erfolgreich.
- Git-Objektprüfung im Klon: erfolgreich.
- Wiederherstellbarkeit der Git-Objekte ist damit für diesen Test belegt; ein regelmäßiger Backup- und Restore-Prozess ist daraus noch nicht abgeleitet.

## Recovery-Leitlinie

Im Recovery-Fall zuerst eine Arbeitskopie aus dem Bundle erzeugen und dort `git fsck` ausführen. Erst danach Branches und Remotes prüfen. Die archivierte Historie bleibt lokal und wird nicht mit der öffentlichen Historie zusammengeführt oder veröffentlicht.

## Einschränkungen

Aufbewahrungsort, Zugriffsschutz, Verschlüsselung, regelmäßige Erneuerung und ein zweiter unabhängiger Recovery-Test sind noch festzulegen. Das Bundle kann Inhalte enthalten, die bewusst nicht öffentlich gemacht werden.
