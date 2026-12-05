# TN-2026-014 – Errori di accesso temporanei dopo l'avvio di Sametime

Stato: osservato; causa dell'avvio ritardato di Community ancora aperta

## Ambiente

Sametime 12.0.3 Chat-only in un laboratorio K3s a nodo singolo. Il test del 2026-12-05 ha seguito un riavvio forzato con `k3s-killall.sh`, non un arresto ordinato.

## Sintomo

Kubernetes indicava già il Proxy come Ready, ma la sua connessione a Community non era ancora disponibile. Un tentativo di accesso ha ricevuto HTTP 401. Il log del Proxy indicava che il Proxy non era connesso a Community e che gli accessi dei client sarebbero falliti. Dopo l'attivazione della connessione a Community, l'accesso è riuscito.

## Cronologia osservata

| Ora (CET) | Osservazione |
|---|---|
| 20:16:47 | `ExecMainStart` di K3s |
| 20:16:54 | K3s active |
| 20:17:11 | Auth in ascolto |
| 20:17:22 | Applicazione Proxy avviata |
| 20:17:49 | Login `POST` di Auth con HTTP 401; Proxy non ancora connesso a Community |
| 20:18:07 | Istantanea: Proxy Ready, Community 1/2, MUX 0/1 |
| 20:18:58 | Proxy `communityConnected=true` |
| 20:19:09 | Login HTTP 200 |

Dall'avvio di K3s al login riuscito sono trascorsi 142 secondi. Tra il tentativo fallito e quello riuscito sono trascorsi 80 secondi; tra la connessione confermata a Community e il successo, 11 secondi.

## Interpretazione

L'osservazione dimostra una finestra di avvio in cui lo stato Ready del Proxy in Kubernetes non garantiva l'effettiva disponibilità del login. Non dimostra la causa del ritardo di Community. Gruppi LDAP, policy e cache sono ipotesi non confermate. Il log di Community non è ancora stato esaminato per individuare questa causa.

Un rollout precedente del Proxy, dalle 20:10:49 alle 20:11:08, è durato 19 secondi. Il primo accesso osservato successivamente è riuscito, ma non ne è stato misurato l'orario esatto.

## Proposte e convalida aperta

Per rendere più robusta l'esperienza utente occorre valutare:

- subordinare la readiness del Proxy alla connessione a Community;
- restituire HTTP 503 invece di HTTP 401 quando il backend non è disponibile;
- mostrare un messaggio comprensibile durante avvio o riconnessione.

Queste proposte non sono state implementate né testate. Restano aperti riproduzione, analisi dei log di Community e test di readiness positivi e negativi.
