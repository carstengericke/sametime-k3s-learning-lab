# TN-2026-016 – Sametime 12.0.4 mit dem vorhandenen K3s-Traefik vorbereiten

Status: Ingress-Klasse und Weblogin am 2026-12-05 validiert.

## Umgebung

Rocky Linux 9.8, K3s Single Node mit laufendem Traefik und HCL Sametime 12.0.4 Chat-only Single Node ohne Monitoring.

## Zwei Abfragen im Vorbereitungsskript

Die erste Abfrage steuert, ob Sametime einen eigenen Traefik-Controller bereitstellt. Die zweite steuert, welche Ingress-Klasse die Sametime-Ressourcen verwenden sollen.

| Abfrage | Antwort | Wirkung |
|---|---|---|
| `Enable embedded traefik ingress controller (Y/N)? [Y]` | `N` | Den eingebetteten Controller abwählen. |
| `Override ingressClassName [traefik] (Y/N)?` | `N` | Den vorgeschlagenen Klassennamen `traefik` beibehalten. |

Die Antworten passen zu einem Cluster mit vorhandenem Traefik und der Klasse `traefik`. Bei einem anderen Klassennamen die tatsächlich konfigurierte Klasse mit `k3s kubectl get ingressclass` ermitteln und die zweite Antwort daran ausrichten.

## Beobachtung und Validierung

`prepareDeployment.sh` lief mit beiden Antworten durch und erzeugte `custom-values.yaml`. Die Ausgabe meldete außerdem Änderungen an Secret-Templates im entpackten `helm/`-Verzeichnis. Das ausgegebene Installationsbeispiel nennt das Premium-Single-Node-Paket. Für dieses Lab ist das Chat-only-Single-Node-Chart vorgesehen.

Das gepackte Chat-only-Single-Node-Chart wurde mit den erzeugten Values installiert. Im gerenderten Manifest und im Cluster verwendeten beide Sametime-Ingresses `traefik`. Das referenzierte `tls-secret` wurde separat erstellt. Ein LDAP-Testbenutzer konnte sich per HTTPS über den vorhandenen K3s-Traefik anmelden, zuerst im Tunnel und anschließend mit quellbeschränkter Firewallfreigabe. Die genaue Zuordnung der vom Vorbereitungsskript geänderten Templates im entpackten `helm/`-Verzeichnis zum gepackten Chart wurde nicht separat nachgewiesen. Siehe [Rollout](TN-2026-018-sametime-12.0.4-chat-only-installation-and-startup.md) und [HTTPS-Zugriff](TN-2026-019-external-https-access-to-the-training-lab.md).

Erzeugte Values, Secret-Templates, Schlüssel und gerenderte Manifeste bleiben außerhalb des Repositorys. Siehe [Rocky-Lab-Anleitung](../docs/installation/sametime-12.0.4-rocky9.md).
