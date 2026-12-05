# ADR-0001 – Entwicklungs- und Validierungsumgebungen trennen

Status: Angenommen

Datum: 2026-12-05

## Kontext

Das bestehende Ubuntu-Lab `devlab01` enthält den aktuell untersuchten Sametime- und K3s-Stand. Wenn dieselbe Umgebung gleichzeitig weiterentwickelt und zur unabhängigen Prüfung der Installationsanleitung verwendet wird, können vorhandener Zustand und manuelle Eingriffe Fehler verdecken. Für einen reproduzierbaren Lernpfad müssen Entwicklung und Validierung unterscheidbar bleiben.

Der Administrations-Mac dient der Repository-Pflege und der Arbeit mit Codex. Als nächste Entwicklungsreferenz ist eine Hetzner-Cloud-VM vorgesehen. Es wurden noch keine Cloud-Ressourcen erstellt. VM-Typ, Betriebssystemversion, HCL-Supportfähigkeit und der sichere Codex-Zugriff über SSH sind noch zu prüfen.

## Entscheidung

- Der Mac ist die Administrations- und Codex-Umgebung; er ist kein Sametime-Validierungshost.
- Eine noch zu definierende Hetzner-Cloud-VM wird die neue Entwicklungsreferenz für den dokumentierten Aufbau.
- `devlab01` bleibt bis zur unabhängigen Tutorialvalidierung unverändert und dient anschließend als getrennte Validierungsumgebung.
- Entwicklungsergebnisse werden über bereinigte, versionierte Dokumentation und Konfiguration übertragen, nicht durch Kopieren unkontrollierten Laufzeit-Zustands.
- Eine Umgebung gilt nur dann als Validierung, wenn ihre Ausgangslage und Abweichungen dokumentiert sind und die Anleitung ohne Rückgriff auf versteckte Entwicklungsschritte ausgeführt wird.

## Konsequenzen

Die Trennung verbessert die Aussagekraft der Tutorialvalidierung und reduziert das Risiko, dass nicht dokumentierte Reparaturen als Voraussetzung übersehen werden. Sie verursacht zusätzliche Infrastrukturkosten und Pflegeaufwand. Umgebungsunterschiede können eigene Fehlerquellen erzeugen und müssen deshalb ausdrücklich erfasst werden.

## Offene Entscheidungen vor Cloud-Bereitstellung

- Passenden VM-Typ und Ressourcenbedarf festlegen.
- Betriebssystemversion auswählen und Kompatibilität prüfen.
- HCL-Supportstatus von K3s, Cloud-VM und gewähltem Betriebssystem klären.
- SSH-Modell für Administration und Codex prüfen, einschließlich Schlüsseltrennung und minimaler Rechte.
- Sicherheits-, Kosten-, Backup- und Löschkonzept festlegen.

Diese ADR autorisiert keine Cloud-Bereitstellung und erklärt die geplante Architektur nicht als produktionsgeeignet.
