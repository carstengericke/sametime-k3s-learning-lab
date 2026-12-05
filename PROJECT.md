# Sametime on K3s – Learning Lab

## Vision
HCL Sametime in getrennten Entwicklungs- und Validierungsumgebungen betreiben und anhand einer realen Anwendung Kubernetes und K3s erlernen und vermitteln. Die Erkenntnisse werden nachvollziehbar auf GitHub dokumentiert und können als Grundlage für Verbesserungsvorschläge an HCL dienen.

## Zielgruppe
Administratoren, technische Berater und Lernende mit Interesse an Sametime, Linux und Kubernetes.

## Vorgehen
Zuerst eine funktionierende Chat-Installation, anschließend Persistenz, Sicherheit, Betrieb und die Evaluierung produktiver Kundenumgebungen. Fehler, Hypothesen, Tests und Workarounds sind ausdrücklich Teil des Lernpfads. Jede Phase baut auf den vorherigen auf.

Der Mac dient der Administration und Repository-Pflege. Eine noch zu definierende Hetzner-Cloud-VM ist als Entwicklungsreferenz vorgesehen; das bestehende Ubuntu-Lab `devlab01` bleibt bis zur unabhängigen Tutorialvalidierung unverändert. Details und offene Voraussetzungen stehen in [ADR-0001](docs/architecture/decisions/ADR-0001-separate-development-and-validation-environments.md). Es wurden noch keine Cloud-Ressourcen erstellt.

## Abgrenzung
Das Lab ist keine produktionsreife Referenzarchitektur. HCL-Supportfähigkeit und Eignung von K3s für Kunden werden erst später geprüft. Sicherheitsrisiken werden früh dokumentiert; ihre Behebung wird nach Risiko und Lernphase priorisiert. Das Lab bleibt in einer vertrauenswürdigen Testumgebung ohne produktive Daten.

## Erfolgskriterien
Erste Phase: zwei Testbenutzer können sich anmelden und chatten und der Aufbau lässt sich in einer getrennten Umgebung nachvollziehen. Spätere Phasen: reproduzierbare Persistenz- und Recovery-Tests, nachvollziehbare Härtung und eine belegte Bewertung der Produktionseignung.
