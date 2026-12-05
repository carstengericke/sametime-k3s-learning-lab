# Il Proxy risulta Ready prima che il percorso di accesso a Community sia disponibile

ID locale: CASE-2026-003

Stato: bozza

ID caso HCL: in attesa

## Ambiente

Chart gestito Sametime 12.0.3 Chat-Only a nodo singolo in un laboratorio K3s. L'idoneità al supporto per la produzione non è stata stabilita.

## Comportamento osservato

Dopo un riavvio forzato di K3s con `k3s-killall.sh`, Kubernetes indicava il Proxy come Ready prima che il Proxy si connettesse a Community. Un accesso client ha restituito HTTP 401 mentre il Proxy segnalava di non essere connesso a Community e che il login sarebbe fallito. Dopo l'osservazione di `communityConnected=true`, un tentativo successivo ha restituito HTTP 200.

Si è trattato di un riavvio forzato, non di un arresto ordinato o di un riavvio dell'host.

## Evidenze (prive di dati sensibili)

Osservazioni del 2026-12-05, CET:

| Ora | Osservazione |
|---|---|
| 20:16:47 | `ExecMainStart` di K3s |
| 20:16:54 | K3s active |
| 20:17:11 | Auth in ascolto |
| 20:17:22 | Applicazione Proxy avviata |
| 20:17:49 | Il `POST` di login di Auth restituisce HTTP 401; Proxy non connesso a Community |
| 20:18:07 | Proxy Ready, Community 1/2, MUX 0/1 |
| 20:18:58 | Proxy `communityConnected=true` |
| 20:19:09 | Login con HTTP 200 |

Il login riuscito è avvenuto 142 secondi dopo `ExecMainStart` di K3s, 80 secondi dopo il tentativo fallito e 11 secondi dopo la connessione confermata a Community.

Un rollout distinto del Proxy, dalle 20:10:49 alle 20:11:08, è durato 19 secondi e il primo login osservato successivamente è riuscito. L'ora esatta di tale login non è stata acquisita.

## Soluzione temporanea

Attendere che il Proxy abbia stabilito la connessione a Community prima di tentare l'accesso del client. Si tratta di un'osservazione operativa, non di una soluzione di prodotto convalidata o di un contratto di readiness.

## Indagine richiesta

Esaminare perché la readiness del Proxy può essere segnalata prima che il percorso di login dipendente da Community sia utilizzabile e se il controllo possa includere la connettività a Community. Valutare inoltre HTTP 503 invece di HTTP 401 quando il backend è temporaneamente indisponibile e un messaggio chiaro di avvio o riconnessione per il client.

Le proposte relative a readiness, stato HTTP e messaggio utente non sono state implementate né testate nel laboratorio.

## Ambito e stato

La causa dell'avvio ritardato di Community resta sconosciuta. Gruppi LDAP, policy e cache sono ipotesi non confermate e non vengono presentate come cause. Il log di Community non è ancora stato analizzato per questa finestra di avvio. La riproduzione su più riavvii è ancora da effettuare. Non sono inclusi ID di sessione, credenziali, dettagli privati dell'host o log grezzi.
