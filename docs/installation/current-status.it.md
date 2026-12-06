# Stato dell'installazione

## Laboratorio Rocky Linux 9 con Sametime 12.0.4 · 2026-12-06

Dopo la reinstallazione con SELinux Enforcing, tutti i 15 pod erano Ready e sei PVC erano Bound. Community leggeva entrambi i file delle policy e risolveva OpenLDAP tramite DNS. Entrambi gli account di prova hanno effettuato l'accesso via web separatamente. Restano da verificare la chat tra due utenti, un aggiornamento Helm con il post-renderer e il ripristino. Vedere il [tutorial Rocky](sametime-12.0.4-rocky9.it.md) e la [nota tecnica su SELinux](../../technotes/TN-2026-020-selinux-and-sametime-policy-pvc.it.md).

## Laboratorio Ubuntu con Sametime 12.0.3 · 2026-12-05

- K3s e Helm funzionanti. Chart di Sametime installato.
- 16 immagini HCL importate localmente in containerd. La procedura non è stata verificata come standard HCL.
- Il container di inizializzazione MongoDB si è bloccato durante kill/wait dopo aver inizializzato il database. Il comando di arresto nativo di MongoDB ha consentito l'avvio. Sono stati osservati blocchi di segnali da parte di AppArmor, ma manca una correlazione precisa.
- PVC di Files creato manualmente. Files e Scanner 2/2 Ready.
- Nell'ultima rilevazione di questa fase, 10 deployment su 11 erano Ready. OpenLDAP era in ImagePullBackOff a causa del riferimento fisso a `bitnami/openldap:latest`.
- Backup MongoDB creato, con verifica gzip, SHA256 e simulazione. Resta da provare un ripristino effettivo.
- StorageClass con policy Retain e PVC MongoDB predisposti (06b5fb3). PVC in Pending fino all'uso da parte di un pod.
- Overlay Helm per la persistenza MongoDB generato e versionato (a705699), ancora da applicare. MongoDB continua a usare EmptyDir.
- Integrazione Traefik e HTTPS verificate. Un login successivo ha restituito HTTP 200; chat tra due utenti e disponibilità riproducibile del login restano aperte.
- Ultima rilevazione: lo Scanner usava 988 MiB di RAM. Sull'host erano disponibili 1,3 GiB e risultavano occupati 2 GiB di swap. Si tratta di una misurazione puntuale, senza test di carico.

## Passo successivo

Esaminare la causa dell'avvio di Community e la readiness end-to-end, quindi provare la chat tra due utenti. La migrazione di MongoDB resta rinviata alla fase 2. Preparare con cura ogni aggiornamento Helm: la ricreazione del pod può causare la perdita dei dati MongoDB.

<!-- openldap-validation-2026-12-05 -->
## OpenLDAP – Avanzamento al 2026-12-05

Tutti gli undici deployment erano Running. Bind amministrativo e ricerca LDAP riusciti. Presenti due utenti di prova. Restavano aperti il bind utente, Traefik, HTTPS e il test della chat. Si indaga su un riavvio durante l'inizializzazione associato a un errore di segnale. La persistenza MongoDB e LDAP resta nella fase 2.

## Stato consolidato al 2026-12-05

Tutti gli undici deployment sono Running. Entrambi i bind LDAP, HTTPS e l'accesso a Community sono riusciti. L'accesso dal client web fallisce nella fase UserInfo. Le policy sono un'ipotesi ancora da confermare nel backlog. MongoDB e LDAP usano ancora EmptyDir. L'installazione resta un ambiente di laboratorio.

## Baseline pre-cloud v0.1.2

Un test di avvio successivo ha mostrato prima HTTP 401, mentre il Proxy non era ancora connesso a Community, e poi HTTP 200. La causa dell'avvio ritardato di Community è aperta; gruppi LDAP, policy e cache non sono dimostrati. Vedere [EXP-2026-001](../../experiments/EXP-2026-001-sametime-startup-and-login-readiness.it.md).

Il test ha usato `k3s-killall.sh` e non era un arresto ordinato, un riavvio dell'host o un test di persistenza. MongoDB e LDAP restano su `emptyDir`; ripristino effettivo, migrazione MongoDB e persistenza LDAP sono aperti. L'ambiente di sviluppo cloud pianificato non è stato ancora predisposto.
