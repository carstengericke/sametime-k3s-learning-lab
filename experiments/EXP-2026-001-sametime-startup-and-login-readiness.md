# EXP-2026-001 – Sametime-Start und Login-Bereitschaft

Status: Abgeschlossen für die beobachtete Zeitlinie; Ursache offen

Datum: 2026-12-05

Umgebung: Sametime 12.0.3 Chat-only, K3s Single Node

## Fragestellung

Wie verhält sich die Anmeldung nach einem Proxy-Rollout und nach einem erzwungenen K3s-Neustart? Zeigt die Kubernetes-Readiness des Proxy zuverlässig an, dass die Community-Anmeldung möglich ist?

## Grenzen der Evidenz

Die folgenden Ergebnisse stammen aus zwei beobachteten Abläufen. Es wurden keine unbereinigten Logs, Session-IDs oder Zugangsdaten übernommen. Experiment B nutzte `k3s-killall.sh` und war kein geordneter Shutdown, kein Host-Reboot und kein Persistenztest.

## Experiment A – Proxy-Rollout

### Ablauf und Beobachtung

- Start des Rollouts: 20:10:49 CET.
- Ende des Rollouts: 20:11:08 CET.
- Gemessene Rollout-Dauer: 19 Sekunden.
- Die erste danach beobachtete Anmeldung war erfolgreich.

Die genaue Zeit dieser Anmeldung wurde nicht erfasst. Deshalb lässt sich aus Experiment A keine exakte Zeit bis zur Login-Bereitschaft ableiten.

## Experiment B – erzwungener K3s-Neustart

### Ablauf und Beobachtung

| Zeitpunkt (CET) | Beobachtung |
|---|---|
| 20:16:47 | K3s `ExecMainStart` |
| 20:16:54 | K3s active |
| 20:17:11 | Auth lauscht |
| 20:17:22 | Proxy-Anwendung gestartet |
| 20:17:49 | Auth `POST` Login HTTP 401; Proxy meldet fehlende Community-Verbindung |
| 20:18:07 | Snapshot: Proxy Ready, Community 1/2, MUX 0/1 |
| 20:18:58 | Proxy `communityConnected=true` |
| 20:19:09 | Login HTTP 200 |

### Abgeleitete Zeitspannen

- K3s `ExecMainStart` bis erfolgreicher Login: 142 Sekunden.
- Fehlgeschlagener bis erfolgreicher Loginversuch: 80 Sekunden.
- Bestätigte Community-Verbindung bis erfolgreicher Login: 11 Sekunden.

## Ergebnis

Experiment B zeigt ein Zeitfenster, in dem der Proxy als Ready erschien, obwohl er noch nicht mit der Community verbunden war und eine Client-Anmeldung fehlschlug. Nach bestätigter Community-Verbindung gelang die Anmeldung. Die vorhandene Proxy-Readiness bildet die Ende-zu-Ende-Login-Bereitschaft in diesem Ablauf daher nicht zuverlässig ab.

## Nicht nachgewiesen

- Ursache des verzögerten Community-Starts.
- Beteiligung von LDAP-Gruppen, Policies oder Caches.
- Reproduzierbarkeit über mehrere Neustarts.
- Datenpersistenz nach `k3s-killall.sh` oder Host-Reboot.

Das Community-Log wurde für die Startursache noch nicht ausgewertet.

## Folgemaßnahmen

- Community-Logs für das Startfenster auswerten und den Ablauf wiederholen.
- Readiness prüfen, die eine bestehende Community-Verbindung berücksichtigt.
- HTTP 503 statt HTTP 401 bei nicht verfügbarem Backend evaluieren.
- Eine verständliche Start- beziehungsweise Wiederverbindungsmeldung evaluieren.

Die drei Produktvorschläge sind noch nicht implementiert oder getestet. Siehe [TN-2026-014](../technotes/TN-2026-014-temporary-login-failures-after-sametime-startup.md), [TN-2026-015](../technotes/TN-2026-015-k3s-restart-and-ephemeral-storage-risks.md) und [CASE-2026-003](../cases/hcl/CASE-2026-003-temporary-login-failures-after-startup/case.md).
