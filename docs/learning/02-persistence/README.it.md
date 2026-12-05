# 02 – Persistenza e gestione dei dati

Prerequisito: installazione di base funzionante.

Contenuti: EmptyDir, PV, PVC, StorageClass, provisioning dinamico, Delete/Retain, replica set MongoDB, persistenza LDAP, backup e ripristino.

Esercitazione: eseguire il backup, provare il ripristino, migrare MongoDB su archiviazione persistente e controllare la ricreazione del pod. I manifest predisposti in `config/kubernetes` e `config/helm` preparano la migrazione, che è ancora da effettuare.

Convalida: i dati di prova restano disponibili e il ripristino viene dimostrato con una prova pratica. Aggiungere poi l'automazione dei backup.

Il riavvio forzato di K3s osservato finora non è una prova di persistenza. [TN-2026-015](../../../technotes/TN-2026-015-k3s-restart-and-ephemeral-storage-risks.it.md) descrive i rischi e gli scenari da verificare separatamente.
