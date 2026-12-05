# Stato dell'installazione

Aggiornato al 2026-12-05.

- K3s e Helm funzionanti. Chart di Sametime installato.
- 16 immagini HCL importate localmente in containerd. La procedura non è stata verificata come standard HCL.
- Il container di inizializzazione MongoDB si è bloccato durante kill/wait dopo aver inizializzato il database. Il comando di arresto nativo di MongoDB ha consentito l'avvio. Sono stati osservati blocchi di segnali da parte di AppArmor, ma manca una correlazione precisa.
- PVC di Files creato manualmente. Files e Scanner 2/2 Ready.
- Nell'ultima rilevazione di questa fase, 10 deployment su 11 erano Ready. OpenLDAP era in ImagePullBackOff a causa del riferimento fisso a `bitnami/openldap:latest`.
- Backup MongoDB creato, con verifica gzip, SHA256 e simulazione. Resta da provare un ripristino effettivo.
- StorageClass con policy Retain e PVC MongoDB predisposti (06b5fb3). PVC in Pending fino all'uso da parte di un pod.
- Overlay Helm per la persistenza MongoDB generato e versionato (a705699), ancora da applicare. MongoDB continua a usare EmptyDir.
- Integrazione Traefik, HTTPS, accesso e chat ancora da verificare in questa fase.
- Ultima rilevazione: lo Scanner usava 988 MiB di RAM. Sull'host erano disponibili 1,3 GiB e risultavano occupati 2 GiB di swap. Si tratta di una misurazione puntuale, senza test di carico.

## Passo successivo

Avviare OpenLDAP, poi configurare Ingress e HTTPS e provare la chat. La migrazione di MongoDB è rinviata alla fase 2. Preparare con cura ogni aggiornamento Helm: la ricreazione del pod può causare la perdita dei dati MongoDB.

<!-- openldap-validation-2026-12-05 -->
## OpenLDAP – Avanzamento al 2026-12-05

Tutti gli undici deployment erano Running. Bind amministrativo e ricerca LDAP riusciti. Presenti due utenti di prova. Restavano aperti il bind utente, Traefik, HTTPS e il test della chat. Si indaga su un riavvio durante l'inizializzazione associato a un errore di segnale. La persistenza MongoDB e LDAP resta nella fase 2.

## Stato consolidato al 2026-12-05

Tutti gli undici deployment sono Running. Entrambi i bind LDAP, HTTPS e l'accesso a Community sono riusciti. L'accesso dal client web fallisce nella fase UserInfo. Le policy sono un'ipotesi ancora da confermare nel backlog. MongoDB e LDAP usano ancora EmptyDir. L'installazione resta un ambiente di laboratorio.
