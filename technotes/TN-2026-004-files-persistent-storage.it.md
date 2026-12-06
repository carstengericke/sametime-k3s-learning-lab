# TN-2026-004 – Persistent Volume Claim mancante per Sametime Files

## Metadati

- Data: 2026-12-05
- Prodotto: HCL Sametime 12.0.3
- Piattaforma: K3s a nodo singolo
- Host (esempio): lab-node.example
- Namespace: sametime
- Stato: risolto

## Problema

Dopo l'installazione del chart gestito, il deployment Files rimane in stato Pending.

## Messaggio di errore

    persistentvolumeclaim "sametime-files-pvc" not found

## Causa

Il deployment Files richiede un Persistent Volume Claim denominato sametime-files-pvc, che non è stato predisposto in questa installazione.

## Soluzione

È stato creato un Persistent Volume Claim usando il provisioner Local Path già disponibile in K3s.

- PVC: sametime-files-pvc
- StorageClass: local-path
- Modalità di accesso: ReadWriteOnce
- Capacità richiesta: 10 GiB

Il manifest Kubernetes si trova in:

    config/kubernetes/sametime-files-pvc.yaml

## Installazione

    kubectl apply -f config/kubernetes/sametime-files-pvc.yaml

## Convalida

    kubectl get pvc -n sametime
    kubectl get pods -n sametime

## Risultato

- Persistent Volume Claim: Bound
- Pod Files: 2/2 Running
- L'aggiornamento Helm non è necessario.
- Il chart originale HCL può restare invariato.

## Limiti

La StorageClass local-path usa la policy di recupero Delete. Eliminando il PVC si rischia di perdere i dati memorizzati.

La capacità di 10 GiB è stata scelta per l'ambiente di test. Non corrisponde a un requisito minimo HCL verificato. L'archiviazione Local Path non offre alta disponibilità e, per impostazione predefinita, non applica una quota di spazio corrispondente alla capacità richiesta.

## Riferimenti

- Manifest Kubernetes: config/kubernetes/sametime-files-pvc.yaml

## Aggiornamento – laboratorio Rocky con 12.0.4

Anche il chart 12.0.4 Chat-only a nodo singolo faceva riferimento a `sametime-files-pvc` senza definirlo. Il manifest esistente da 10 GiB è stato applicato prima di Helm. Il PVC è passato da `Pending` a `Bound` e Files ha raggiunto `2/2 Ready`. Caricamento dei file e ripristino restano da provare. Vedere [TN-2026-018](TN-2026-018-sametime-12.0.4-chat-only-installation-and-startup.it.md).
