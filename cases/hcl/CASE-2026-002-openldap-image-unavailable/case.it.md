# Immagine OpenLDAP integrata non disponibile nel chart gestito di Sametime 12.0.3

## Ambiente

Chart gestito Sametime 12.0.3 Chat-Only a nodo singolo, portatile Ubuntu, laboratorio K3s. Il supporto per l'uso in produzione resta da verificare.

## Problema

Il deployment OpenLDAP integrato imposta in modo fisso `docker.io/bitnami/openldap:latest` e `imagePullPolicy: Always`. Il download dell'immagine ha restituito NotFound e il pod è entrato nello stato ImagePullBackOff.

## Riproduzione e soluzione temporanea

Installare il chart gestito con OpenLDAP integrato abilitato. Esaminare gli eventi del pod. Nel laboratorio è stato possibile scaricare `docker.io/bitnamilegacy/openldap:2.6.10`. Una Strategic Merge Patch ha cambiato l'immagine e impostato la policy di download su IfNotPresent. Il rollout è riuscito. Il bind amministrativo e la ricerca LDAP hanno restituito entrambi gli utenti di esempio.

La prima inizializzazione ha inoltre segnalato `kill: Permission denied` alla riga 64 di `/opt/bitnami/scripts/libservice.sh` ed è terminata con codice 1. Il riavvio del container ha ripristinato il servizio. Un errore analogo nell'invio di segnali si è verificato durante l'inizializzazione di MongoDB. La causa a livello di runtime è ancora oggetto di indagine.

## Miglioramenti richiesti

Fornire un riferimento a un'immagine supportata e mantenuta, rendere configurabili repository, tag, digest e policy di download tramite i valori Helm e verificare la disponibilità delle immagini esterne per le versioni supportate. Chiarire quali alternative sono supportate e valutare una gestione robusta degli errori di inizializzazione. L'immagine legacy è una soluzione temporanea riservata al laboratorio e non è raccomandata per la produzione.
