# ADR-0001 – Entwicklungs- und Validierungsumgebungen trennen

Status: Angenommen

Datum: 2026-12-05

## Kontext

Das bestehende Ubuntu-Lab enthält den ursprünglichen Stand mit Sametime 12.0.3. Wenn dieselbe Umgebung gleichzeitig weiterentwickelt und zur unabhängigen Prüfung der Installationsanleitung verwendet wird, können vorhandener Zustand und manuelle Eingriffe Fehler verdecken. Für einen reproduzierbaren Lernpfad müssen Entwicklung und Validierung unterscheidbar bleiben.

Der Administrations-Mac dient der Repository-Pflege und der Arbeit mit Codex. Vor dem Cloud-Aufbau war Hetzner vorgesehen. Für den tatsächlichen Aufbau wurde IONOS mit Rocky Linux 9 gewählt.

## Entscheidung

- Der Mac dient der Administration und der Arbeit mit Codex.
- Die Entwicklungs- und Schulungsreferenz ist eine IONOS-VM (Memory Cube M) mit Rocky Linux 9.8 und Sametime 12.0.4. Sie verwendet ein eigenes Lab-LAN. SSH und der geprüfte HTTPS-Zugriff sind auf einzelne Quelladressen beschränkt.
- Das Ubuntu-Lab bleibt bis zur unabhängigen Tutorialvalidierung unverändert und dient anschließend als getrennte Validierungsumgebung.
- Entwicklungsergebnisse werden über bereinigte, versionierte Dokumentation und Konfiguration übertragen, nicht durch Kopieren unkontrollierten Laufzeit-Zustands.
- Eine Umgebung gilt nur dann als Validierung, wenn ihre Ausgangslage und Abweichungen dokumentiert sind und die Anleitung ohne Rückgriff auf versteckte Entwicklungsschritte ausgeführt wird.

## Konsequenzen

Die Trennung verbessert die Aussagekraft der Tutorialvalidierung und reduziert das Risiko, dass nicht dokumentierte Reparaturen als Voraussetzung übersehen werden. Sie verursacht zusätzliche Infrastrukturkosten und Pflegeaufwand. Umgebungsunterschiede können eigene Fehlerquellen erzeugen und müssen deshalb ausdrücklich erfasst werden.

Der Weblogin auf der IONOS-VM ist belegt. Für die unabhängige Tutorialvalidierung ist ein gesonderter Durchlauf vorgesehen. Siehe [Provisionierung und K3s](../../../technotes/TN-2026-017-ionos-provisioning-and-rocky-k3s.md) und [Sametime-Installation](../../../technotes/TN-2026-018-sametime-12.0.4-chat-only-installation-and-startup.md).

## Offene Punkte

- Ressourcenbedarf für weitere Tests messen.
- HCL-Supportstatus von K3s, Cloud-VM und gewähltem Betriebssystem klären.
- Den bereits genutzten administrativen SSH-Zugriff um ein geprüftes Codex-Zugriffsmodell ergänzen.
- Sicherheits- und Backup-Konzept sowie den vollständigen Rückbau praktisch prüfen.

Die Entscheidung gilt für Entwicklung und Schulung. Eine Produktionseignung wäre gesondert zu prüfen.
