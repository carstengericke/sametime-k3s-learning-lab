# TN-2026-003 – Immagine OpenLDAP non disponibile

Aggiornato al 2026-12-05. Sametime 12.0.3 Chat-Only, laboratorio K3s.

## Problema

Il chart usa un riferimento fisso a `docker.io/bitnami/openldap:latest` con policy `Always`. Il download ha restituito NotFound e il pod è rimasto in ImagePullBackOff.

## Soluzione temporanea

Il comando `sudo k3s crictl pull docker.io/bitnamilegacy/openldap:2.6.10` è riuscito. La Strategic Merge Patch versionata imposta l'immagine alternativa e `IfNotPresent` (commit `5c6a8be`).

## Risultato

Il rollout è riuscito e OpenLDAP 2.6.10 è in esecuzione. Il bind amministrativo e la ricerca restituiscono user01 e user02. Il bind anonimo viene rifiutato. Il bind utente e l'accesso a Sametime restano da verificare.

Al primo avvio, `libservice.sh` ha segnalato `kill: Permission denied` alla riga 64 ed è terminato con codice 1. Dopo il riavvio del container, slapd si è avviato usando i dati già presenti in EmptyDir. Il possibile collegamento con AppArmor resta da verificare.

## Limiti

Il supporto HCL e la manutenzione di sicurezza dell'immagine legacy non sono confermati. I dati in EmptyDir non sopravvivono alla ricreazione del pod. Helm può sovrascrivere la patch applicata al cluster. Riservare la procedura a un laboratorio isolato.
