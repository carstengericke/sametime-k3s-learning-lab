# TN-2026-017 – IONOS-Provisionierung und K3s auf Rocky Linux 9

Status: Erstaufbau am 2026-12-05 beobachtet. Ein vollständiger Wiederholungsaufbau steht aus.

## Umgebung

IONOS Memory Cube M in Berlin mit 4 vCPU, 16 GiB RAM, 240 GB Speicher und Rocky Linux 9.8 (x86_64). Die Schulungs-VM verwendet eine Netzwerkschnittstelle in einem eigenen öffentlichen Lab-LAN. SSH war beim Aufbau auf eine Admin-Quell-IP beschränkt.

## IPv4-Reservierung und Fortsetzung

Das Provisionierungsskript legte zuerst das Lab-LAN an. Danach wies IONOS die statische IPv4-Reservierung wegen des persönlichen Limits für reservierte Adressen mit HTTP 422 zurück. Zu diesem Zeitpunkt war noch keine VM erstellt. Beim zweiten Lauf wurde das anhand von ID, Name und Status geprüfte Lab-LAN wiederverwendet. IONOS wies der neuen VM eine dynamische öffentliche IPv4 per DHCP zu.

Die Wiederaufnahme ist in der [IONOS-Anleitung](../docs/installation/ionos-rocky9-k3s.md#nach-einem-abgelehnten-ipv4-antrag-fortsetzen) beschrieben. Die DHCP-Adresse kann sich bei einer Deallokation oder nach Entfernen der Netzwerkschnittstelle ändern.

## K3s-Registrierung und Helm

Auf der VM wurden K3s `v1.37.2+k3s1` und das SELinux-Paket installiert. Unmittelbar nach `systemctl is-active` meldete die Prüfung `no matching resources found`, weil der Node zu diesem Zeitpunkt noch nicht in der Kubernetes-API sichtbar war. Die anschließende manuelle Prüfung bestätigte einen `Ready`-Node sowie lauffähige CoreDNS-, Traefik- und Local-Path-Komponenten. Ein Neustart war dafür nicht erforderlich.

Das aktualisierte Skript wartet auf die Registrierung des Nodes und die Existenz des CoreDNS-Deployments, bevor es deren Bereitschaft prüft. Helm 3.22.1 wurde auf der VM mit SHA256-Prüfung manuell installiert, und `helm list -A` bestätigte den Zugriff. Dieser Helm-Schritt ist inzwischen im Skript enthalten.

## Grenzen

DHCP, SSH, K3s und Helm wurden auf der VM praktisch geprüft. Der vollständige Ablauf mit der nachträglich ergänzten Automatisierung wurde noch nicht von einer frischen VM aus wiederholt. HCL-Supportfähigkeit und vollständiger Rückbau bleiben offen.
