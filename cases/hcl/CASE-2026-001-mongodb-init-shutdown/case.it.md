# Il container di inizializzazione di MongoDB si blocca dopo l'inizializzazione

ID locale: CASE-2026-001 | Stato: bozza | ID caso HCL: in attesa

## Ambiente

HCL Sametime 12.0.3 con chart Helm gestito Chat-only a nodo singolo, immagine MongoDB integrata `mongo:7.0` (versione di patch e digest esatti non registrati), K3s v1.37.2+k3s1, Ubuntu 26.04.1 LTS e containerd 2.3.7-k3s1. Le immagini HCL sono state importate localmente in containerd. Il supporto HCL per questa combinazione di piattaforme non è stato verificato.

## Comportamento osservato

Il 5 dicembre 2026 l'inizializzazione del database ha raggiunto il messaggio finale, ma il container di inizializzazione è rimasto attivo. Il container principale di MongoDB non è riuscito ad avviarsi e i servizi Sametime dipendenti hanno ripetutamente fallito l'inizializzazione.

## Evidenze

```text
**** Initialization complete
sh: 25: kill: Permission denied
```

Lo script di inizializzazione ha tentato di terminare correttamente il processo MongoDB e ne ha poi atteso l'uscita.

Dall'ispezione dei processi è risultato che sia PID 1 (shell) sia PID 9 (mongod) erano in esecuzione come root. Il `securityContext` del pod era `{}` e non risultava alcun `securityContext` esplicito per il container di inizializzazione.

## Soluzione temporanea

Comando eseguito nel container di inizializzazione in esecuzione:

```bash
kubectl exec -n sametime deployment/sametime-mongo \
  -c init-mongo -- mongosh --quiet --eval \
  'db.adminCommand({shutdown: 1})'
```

Il comando ha restituito il codice di uscita 137. MongoDB è poi passato a 1/1 Running, seguito da admin, auth, annotations, search e proxy. Il chart e le impostazioni di sicurezza sono rimasti invariati. La causa esatta del codice 137 e la corretta conclusione dell'arresto rimangono da verificare.

## Indagine richiesta

Indagare il rifiuto del segnale SIGTERM e confermare quali versioni della piattaforma sono supportate. Valutare un comando di arresto nativo di MongoDB come alternativa o ripiego, con gestione esplicita degli errori, attesa limitata e verifica dell'avvenuta inizializzazione. Fornire una correzione o una soluzione temporanea supportata.

## Ambito e stato

La soluzione temporanea è stata osservata in una sola installazione di laboratorio. La causa principale resta da determinare. Il comportamento al riavvio, la persistenza e la riproducibilità su un database vuoto devono ancora essere verificati. I problemi di OpenLDAP e dell'archiviazione dei file sono separati. Il caso non è ancora stato inviato al supporto.

## Evidenze aggiuntive (2026-12-05)

In un container Bitnami OpenLDAP separato, durante l'inizializzazione due invocazioni di `kill` hanno ricevuto un errore di autorizzazione. Le voci corrispondenti nel registro di audit del kernel mostrano che AppArmor ha negato un SIGTERM inviato da `setup.sh`, sotto `cri-containerd.apparmor.d`, a un profilo destinatario sovrapposto. L'osservazione sostiene l'ipotesi di una stessa interazione tra runtime e meccanismi di sicurezza. La correlazione diretta tra i processi coinvolti nel guasto MongoDB resta da stabilire. Valutare la robustezza della gestione degli errori di inizializzazione e le configurazioni runtime supportate.
