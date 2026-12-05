# EXP-2026-001 – Avvio di Sametime e disponibilità del login

Stato: completato per la cronologia osservata; causa ancora aperta

Data: 2026-12-05

Ambiente: Sametime 12.0.3 Chat-only, K3s a nodo singolo

## Domanda

Come si comporta il login dopo un rollout del Proxy e dopo un riavvio forzato di K3s? La readiness Kubernetes del Proxy indica in modo affidabile che l'accesso a Community è possibile?

## Limiti delle evidenze

I risultati derivano da due sequenze osservate. Non sono stati riportati log non redatti, ID di sessione o credenziali. L'esperimento B ha usato `k3s-killall.sh`: non era un arresto ordinato, un riavvio dell'host o un test di persistenza.

## Esperimento A – rollout del Proxy

### Procedura e osservazione

- Inizio del rollout: 20:10:49 CET.
- Fine del rollout: 20:11:08 CET.
- Durata misurata: 19 secondi.
- Il primo accesso osservato successivamente è riuscito.

L'ora esatta del login non è stata rilevata. Non è quindi possibile ricavare dall'esperimento A un tempo preciso fino alla disponibilità del login.

## Esperimento B – riavvio forzato di K3s

### Procedura e osservazione

| Ora (CET) | Osservazione |
|---|---|
| 20:16:47 | `ExecMainStart` di K3s |
| 20:16:54 | K3s active |
| 20:17:11 | Auth in ascolto |
| 20:17:22 | Applicazione Proxy avviata |
| 20:17:49 | Login `POST` di Auth con HTTP 401; Proxy segnala l'assenza della connessione a Community |
| 20:18:07 | Istantanea: Proxy Ready, Community 1/2, MUX 0/1 |
| 20:18:58 | Proxy `communityConnected=true` |
| 20:19:09 | Login HTTP 200 |

### Intervalli derivati

- Da `ExecMainStart` di K3s al login riuscito: 142 secondi.
- Dal tentativo fallito a quello riuscito: 80 secondi.
- Dalla connessione confermata a Community al login riuscito: 11 secondi.

## Risultato

L'esperimento B mostra una finestra in cui il Proxy risultava Ready pur non essendo ancora connesso a Community, mentre un accesso client falliva. Dopo la conferma della connessione a Community, l'accesso è riuscito. In questa sequenza, la readiness esistente del Proxy non rappresentava quindi in modo affidabile la disponibilità end-to-end del login.

## Aspetti non dimostrati

- Causa dell'avvio ritardato di Community.
- Coinvolgimento di gruppi LDAP, policy o cache.
- Riproducibilità in più riavvii.
- Persistenza dei dati dopo `k3s-killall.sh` o il riavvio dell'host.

Il log di Community non è ancora stato esaminato per individuare la causa dell'avvio ritardato.

## Azioni successive

- Esaminare i log di Community nella finestra di avvio e ripetere la sequenza.
- Valutare una readiness che consideri la connessione attiva a Community.
- Valutare HTTP 503 invece di HTTP 401 quando il backend non è disponibile.
- Valutare un messaggio comprensibile durante avvio o riconnessione.

Le tre proposte di prodotto non sono ancora state implementate né testate. Vedere [TN-2026-014](../technotes/TN-2026-014-temporary-login-failures-after-sametime-startup.it.md), [TN-2026-015](../technotes/TN-2026-015-k3s-restart-and-ephemeral-storage-risks.it.md) e [CASE-2026-003](../cases/hcl/CASE-2026-003-temporary-login-failures-after-startup/case.it.md).
