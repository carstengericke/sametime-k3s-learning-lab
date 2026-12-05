# Sametime on K3s – Learning Lab

## Vision
HCL Sametime auf einem Ubuntu-Laptop betreiben und anhand einer realen Anwendung Kubernetes und K3s erlernen und vermitteln. Die Erkenntnisse sollen später auf GitHub veröffentlicht werden und Verbesserungsvorschläge an HCL ermöglichen.

## Zielgruppe
Administratoren, technische Berater und Lernende mit Interesse an Sametime, Linux und Kubernetes.

## Vorgehen
Zuerst eine funktionierende Chat-Installation, anschließend Persistenz, Sicherheit, Betrieb und die Evaluierung produktiver Kundenumgebungen. Fehler, Hypothesen, Tests und Workarounds sind ausdrücklich Teil des Lernpfads. Jede Phase baut auf den vorherigen auf.

## Abgrenzung
Das Lab ist keine produktionsreife Referenzarchitektur. HCL-Supportfähigkeit und Eignung von K3s für Kunden werden erst später geprüft. Sicherheitsrisiken werden früh dokumentiert; ihre Behebung wird nach Risiko und Lernphase priorisiert. Das Lab bleibt in einer vertrauenswürdigen Testumgebung ohne produktive Daten.

## Erfolgskriterien
Erste Phase: zwei Testbenutzer können sich anmelden und chatten. Spätere Phasen: reproduzierbare Persistenz- und Recovery-Tests, nachvollziehbare Härtung und eine belegte Bewertung der Produktionseignung.
