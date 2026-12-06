# TN-2026-015 – Riavvio di K3s e rischi dell'archiviazione effimera

Stato: rischio di configurazione confermato; perdita dei dati e ripristino non convalidati in pratica

## Ambiente

Sametime 12.0.3 in un laboratorio K3s a nodo singolo. MongoDB e OpenLDAP usano attualmente `emptyDir`. Per MongoDB sono stati predisposti una StorageClass con policy Retain, un PVC da 30 GiB e un override Helm, ma la migrazione non è stata eseguita.

## Osservazione

Il 2026-12-05 K3s è stato arrestato forzatamente con `k3s-killall.sh` e poi riavviato. Non si è trattato né di un arresto ordinato di Sametime/K3s né di un riavvio dell'host. Il test riguardava la sequenza di avvio e gli errori temporanei di accesso, non la persistenza dei dati.

## Rischio

`emptyDir` è legato alla vita del relativo pod. Il solo riavvio di K3s non equivale quindi alla ricreazione del pod e non dimostra né persistenza né perdita dei dati. La ricreazione o ripianificazione dei pod e alcuni flussi di upgrade o rollback possono eliminare i dati effimeri di MongoDB e LDAP.

Il PVC MongoDB predisposto richiede 30 GiB da `local-path-retain`. A causa di `WaitForFirstConsumer`, resta Pending finché non viene utilizzato da un pod compatibile. L'override Helm esistente fa riferimento al claim, ma non è ancora stato applicato. È stato eseguito un dry run del backup; restano aperti il ripristino effettivo e la migrazione MongoDB. Non è stata ancora convalidata una soluzione di persistenza LDAP.

## Sequenza di test prudente

Prima di test distruttivi sulla persistenza servono dati di prova, un backup realmente ripristinabile, criteri di verifica e un piano di rollback. Provare quindi separatamente:

1. Riavvio del servizio o di K3s senza ricreare i pod.
2. Ricreazione controllata dei pod.
3. Riavvio dell'host.
4. Migrazione di MongoDB sul PVC e ripristino.
5. Persistenza e ripristino di LDAP.

## Convalida e limiti

Il riavvio forzato non costituisce una prova di persistenza. In questo contesto non è stato documentato alcun riavvio dell'host come test di persistenza. La policy Retain non protegge automaticamente un volume già predisposto da errori applicativi, perdita del nodo o assenza di backup. Finché ripristino e migrazione non saranno dimostrati in pratica, i dati MongoDB e LDAP del laboratorio devono essere considerati a rischio.

## Aggiornamento – laboratorio Rocky con 12.0.4

La nuova installazione su Rocky con Sametime 12.0.4 ha mostrato PVC MongoDB per dati e log in stato `Bound`. Non è stata eseguita una migrazione dal precedente laboratorio Ubuntu. Persistenza dopo la ricreazione dei pod e ripristino restano da verificare. Vedere [TN-2026-018](TN-2026-018-sametime-12.0.4-chat-only-installation-and-startup.it.md).
