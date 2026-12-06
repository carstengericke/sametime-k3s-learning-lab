# TN-2026-018 – Sametime 12.0.4 Chat-only: installazione e sequenza di avvio

Stato: nuova installazione, accesso web e disponibilità di tutti i pod osservati il 2026-12-05. Chat tra due utenti ancora da verificare.

## Ambiente e installazione

HCL Sametime 12.0.4 Chat-only a nodo singolo senza monitoraggio su Rocky Linux 9.8, K3s `v1.37.2+k3s1` e Helm 3.22.1. La VM è stata predisposta per questa installazione. Si tratta di una nuova installazione, con revisione Helm 1.

Lo ZIP HCL è stato estratto fuori dalla directory di lavoro Git. Dopo `prepareDeployment.sh`, le immagini di `sametime_chatonly.tar` sono state importate in containerd di K3s. Il rendering facoltativo di Helm ha identificato due risorse da predisporre separatamente, il PVC di Files e `tls-secret`. Entrambe sono state create prima di `helm install`.

## Sequenza di avvio osservata

1. Helm ha riportato `deployed`. L'unione dei valori ha generato avvisi su `resources` di Community, Files e Scanner. Il chart segnala la possibilità di questi avvisi con un nodo singolo. L'output non mostra i valori effettivi di CPU e RAM.
2. Circa 30 secondi dopo l'installazione, tutti e sei i PVC erano `Bound`, compresi i PVC per dati e log di MongoDB. Diversi servizi erano ancora in inizializzazione.
3. Durante l'avvio dei container MongoDB, diversi init container `await-mongo` di Sametime hanno segnalato errori e sono ripartiti. Gli eventi di MongoDB mostrano download delle immagini e temporanei errori delle probe di readiness.
4. Nell'istantanea dopo poco più di tre minuti MongoDB era `2/2 Ready`. Auth, Proxy, Web e Files erano pronti. Community era inizialmente a `1/2` e ha raggiunto `2/2` nell'istantanea successiva, dopo circa 4 minuti e 46 secondi.
5. Dopo circa 4 minuti e 46 secondi MUX era a `0/1` con tre riavvii. Successivamente un utente di prova ha effettuato l'accesso dal client web.
6. Nell'istantanea finale, dopo circa 28 minuti, tutti e 15 i pod erano pronti. MUX era a `1/1 Running` con tre riavvii totali, l'ultimo dei quali circa 23 minuti prima. L'istante esatto del passaggio di MUX a `Ready` non è stato rilevato.

## Convalida e limiti

Per diagnosticare l'avvio, controllare prima stato dei pod, PVC ed eventi. In questa esecuzione i servizi in attesa di MongoDB si sono ripresi senza riavvii manuali. I PVC MongoDB in stato `Bound` dimostrano che i volumi sono stati predisposti. Persistenza dopo la ricreazione dei pod e ripristino effettivo restano da verificare. Restano aperti anche la causa dei riavvii iniziali di MUX, la chat tra due utenti e i valori effettivi delle risorse. Vedere la [guida Rocky](../docs/installation/sametime-12.0.4-rocky9.it.md) e la [convalida HTTPS](TN-2026-019-external-https-access-to-the-training-lab.it.md).

Durante la reinstallazione, tutti i pod erano pronti mentre il login web inizialmente falliva. L'accesso è riuscito dopo la modifica SELinux mirata per il PVC delle policy. Vedere [TN-2026-020](TN-2026-020-selinux-and-sametime-policy-pvc.it.md).
