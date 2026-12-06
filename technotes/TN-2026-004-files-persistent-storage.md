# TN-2026-004 – Fehlender Persistent Volume Claim für Sametime Files

## Metadaten

- Datum: 2026-12-05
- Produkt: HCL Sametime 12.0.3
- Plattform: K3s Single Node
- Host (Beispiel): lab-node.example
- Namespace: sametime
- Status: Gelöst

## Problem

Das Files-Deployment verbleibt nach der Installation des
Managed Charts im Status Pending.

## Fehlermeldung

    persistentvolumeclaim "sametime-files-pvc" not found

## Ursache

Das Files-Deployment erwartet einen Persistent Volume Claim
namens sametime-files-pvc, der in der vorliegenden
Installation nicht bereitgestellt wurde.

## Lösung

Ein eigener Persistent Volume Claim wurde mit dem
vorhandenen K3s Local Path Provisioner erstellt.

- PVC: sametime-files-pvc
- StorageClass: local-path
- Access Mode: ReadWriteOnce
- Angeforderte Kapazität: 10 GiB

Das Kubernetes-Manifest befindet sich unter:

    config/kubernetes/sametime-files-pvc.yaml

## Installation

    kubectl apply -f config/kubernetes/sametime-files-pvc.yaml

## Validierung

    kubectl get pvc -n sametime
    kubectl get pods -n sametime

## Ergebnis

- Persistent Volume Claim: Bound
- Files Pod: 2/2 Running
- Kein Helm Upgrade erforderlich.
- Keine Änderung am HCL Original-Chart erforderlich.

## Einschränkungen

Die StorageClass local-path verwendet die Reclaim Policy Delete.
Beim Löschen des PVC können die gespeicherten Daten verloren gehen.

Die angeforderten 10 GiB wurden für die Testumgebung gewählt
und entsprechen keiner verifizierten HCL-Mindestanforderung.
Local Path Storage bietet keine Hochverfügbarkeit und
erzwingt standardmäßig keine entsprechende Speicherplatzquote.

## Referenzen

- Kubernetes-Manifest: config/kubernetes/sametime-files-pvc.yaml

## Nachtrag – Rocky-Lab mit 12.0.4

Auch das Chat-only-Single-Node-Chart 12.0.4 referenzierte `sametime-files-pvc` ohne eigene Definition. Das vorhandene 10-GiB-Manifest wurde vor Helm angewendet. Der PVC wechselte von `Pending` auf `Bound`, Files erreichte `2/2 Ready`. Ein Upload- oder Restore-Test ist damit noch nicht durchgeführt. Siehe [TN-2026-018](TN-2026-018-sametime-12.0.4-chat-only-installation-and-startup.md).
