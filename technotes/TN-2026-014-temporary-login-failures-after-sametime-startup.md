# TN-2026-014 – Temporäre Login-Fehler nach Sametime-Start

Status: Beobachtet; Ursache des verzögerten Community-Starts offen

## Umgebung

Sametime 12.0.3 Chat-only auf einem K3s-Single-Node-Lab. Der Test am 2026-12-05 folgte auf einen erzwungenen Neustart mit `k3s-killall.sh`, nicht auf einen geordneten Shutdown.

## Symptom

Kubernetes meldete den Proxy bereits als Ready, während dessen Verbindung zur Community noch nicht bestand. Ein Anmeldeversuch erhielt HTTP 401. Im Proxy-Log stand sinngemäß, dass der Proxy nicht mit der Community verbunden sei und Client-Anmeldungen fehlschlagen würden. Nach Herstellung der Community-Verbindung war die Anmeldung erfolgreich.

## Beobachtete Zeitlinie

| Zeitpunkt (CET) | Beobachtung |
|---|---|
| 20:16:47 | K3s `ExecMainStart` |
| 20:16:54 | K3s active |
| 20:17:11 | Auth lauscht |
| 20:17:22 | Proxy-Anwendung gestartet |
| 20:17:49 | Auth `POST` Login HTTP 401; Proxy noch nicht mit Community verbunden |
| 20:18:07 | Snapshot: Proxy Ready, Community 1/2, MUX 0/1 |
| 20:18:58 | Proxy `communityConnected=true` |
| 20:19:09 | Login HTTP 200 |

Vom K3s-Start bis zum erfolgreichen Login vergingen 142 Sekunden. Zwischen dem fehlgeschlagenen und dem erfolgreichen Versuch lagen 80 Sekunden, zwischen bestätigter Community-Verbindung und Erfolg 11 Sekunden.

## Einordnung

Die Beobachtung belegt ein Startfenster, in dem eine Kubernetes-Readiness-Anzeige des Proxy nicht dessen tatsächliche Anmeldebereitschaft garantierte. Sie belegt nicht, warum die Community verzögert bereit war. LDAP-Gruppen, Policies und Caches sind unbestätigte Hypothesen. Das Community-Log wurde für diese Ursache noch nicht ausgewertet.

Ein vorausgehender Proxy-Rollout von 20:10:49 bis 20:11:08 dauerte 19 Sekunden; die erste danach beobachtete Anmeldung war erfolgreich. Eine exakte Loginzeit wurde dabei nicht gemessen.

## Vorschläge und offene Validierung

Für eine robustere Nutzererfahrung wären zu prüfen:

- Proxy-Readiness von der Community-Verbindung abhängig machen.
- Bei nicht verfügbarem Backend HTTP 503 statt HTTP 401 liefern.
- Eine verständliche Start- oder Wiederverbindungsmeldung anzeigen.

Diese Vorschläge sind nicht implementiert oder getestet. Reproduktion, Community-Loganalyse und positive wie negative Readiness-Tests bleiben offen.
