# TN-2026-012 – GitHub Repository Migration

Status: Durchgeführt; alte Historie bleibt unveröffentlicht

## Ausgangslage

Das Ubuntu-Repository enthielt 13 Commits, das öffentliche Repository zwei Commits. Zwischen den Historien existierte kein Merge-Base. Ein Merge oder erzwungener Push hätte die Veröffentlichung der alten Historie beziehungsweise das Überschreiben der öffentlichen Historie riskiert.

## Vorgehen

1. Vollständiges Backup als `pre-github-sync-6ad28ea.bundle` erstellt und gemäß [TN-2026-011](TN-2026-011-git-repository-backup-and-recovery.md) geprüft.
2. Die alte Historie lokal unter `archive/pre-publication` erhalten.
3. `main` neu von `origin/main` bei `db753cc` aufgebaut.
4. Einen Push mit Dry Run erfolgreich geprüft.

## Entscheidung

Die alte Historie wird nicht gemergt, rebased oder auf den öffentlichen Remote gepusht. Neue veröffentlichungsfähige Änderungen entstehen ausschließlich auf Basis des öffentlichen `main`. Der Archiv-Branch und das vollständige Bundle sind lokale Recovery-Artefakte.

## Validierung und Schutzmaßnahmen

Der aktuelle lokale `main` und `origin/main` zeigen auf `db753cc`; der Arbeitsbaum war vor diesem Dokumentationsmeilenstein sauber. Der Push-Dry-Run war erfolgreich. Vor jedem späteren Push sind Ziel-Remote, zu übertragende Refs und der Commit-Diff erneut zu prüfen. Insbesondere dürfen `archive/pre-publication`, Bundle-Dateien und andere alte Refs nicht in Push-Refspecs aufgenommen werden.

## Einschränkungen

Die erfolgreiche technische Migration ist kein inhaltlicher Freigabenachweis. Neue Commits benötigen weiterhin eine Sicherheits- und Rechteprüfung. Die alte Historie wurde bewusst nicht veröffentlicht und ist deshalb nicht über den öffentlichen Remote wiederherstellbar.
