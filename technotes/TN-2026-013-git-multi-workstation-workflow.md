# TN-2026-013 – Git Multi-Workstation Workflow

Status: Arbeitsweise festgelegt

## Umgebung

Das Repository wird auf Ubuntu und auf dem Administrations-Mac bearbeitet. Der Mac ist die primäre Administrations- und Codex-Umgebung; der Ubuntu-Host `devlab01` bleibt bis zur unabhängigen Tutorialvalidierung unverändert.

## Branch- und Synchronisationsmodell

- Der öffentliche `main` ist die gemeinsame Basis.
- Vor Arbeitsbeginn Remote-Stand abrufen, Divergenz prüfen und nur Fast-Forward-Integration zulassen.
- Kleine, überprüfbare Commits erstellen und vor dem Push den vollständigen zu veröffentlichenden Diff prüfen.
- Nicht auf beiden Workstations gleichzeitig unabgestimmte Änderungen an denselben Dateien beginnen.
- Die alte Historie unter `archive/pre-publication` bleibt lokal und darf nicht gepusht werden.

Im Migrationsprotokoll wurden für die sichere Git-Nutzung `pull.ff=only`, `push.default=simple` und `fetch.prune=true` festgelegt. Ihre wirksame Konfiguration ist auf jeder Workstation zu prüfen, da sie nicht im Repository versioniert wird. Getrennte SSH-Schlüssel trennen die Workstations. Private Schlüssel und lokale SSH-Konfigurationen werden nicht im Repository gespeichert.

## Wechsel zwischen Workstations

Vor dem Wechsel alle beabsichtigten Änderungen abschließen oder den unvollständigen Stand ausdrücklich dokumentieren. Auf der Ziel-Workstation zuerst Status, Branch, Remote und Abweichung zu `origin/main` prüfen. Bei unerwarteter Divergenz nicht mergen oder erzwingen, sondern zunächst Ursache und Refs sichern.

## Validierung und Einschränkungen

Ein Push-Dry-Run nach der Migration war erfolgreich. Bei der Inventur dieses Arbeitsbaums wurden die drei Git-Werte nicht als wirksame Konfiguration ausgegeben; sie sind deshalb vor dem ersten Pull oder Push auf dem Mac gezielt zu verifizieren. Ein kompletter Hin-und-zurück-Arbeitszyklus mit neuen öffentlichen Commits von beiden Workstations ist noch nicht als eigenständiger Test dokumentiert. Die Einstellungen verhindern nicht jede Fehlbedienung; Ref-Auswahl und Diff müssen weiterhin manuell geprüft werden.
