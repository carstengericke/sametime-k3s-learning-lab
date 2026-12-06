# Roadmap

Aggiornata al 2026-12-05.

| Fase | Obiettivo formativo | Traguardo | Stato |
|---|---|---|---|
| 1 | Installazione di base | Due utenti chattano | In corso |
| 2 | Persistenza | Conservare i dati dopo la ricreazione dei pod e provare il ripristino | Preparazione parziale |
| 3 | Sicurezza | Verificare le misure di sicurezza con test documentati | Da avviare |
| 4 | Esercizio | Riprodurre manutenzione, aggiornamenti e ripristino | Da avviare |
| 5 | Idoneità alla produzione | Valutare idoneità e supporto | Da avviare |

## Priorità attuali

- [x] Risolvere il problema dell'immagine OpenLDAP (soluzione temporanea di laboratorio, bind amministrativo e ricerca verificati)
- [x] Integrare Traefik e l'Ingress di Sametime
- [x] Configurare HTTPS per il laboratorio
- [x] Osservare almeno un login riuscito con HTTP 200
- [x] Verificare l'accesso separato di entrambi gli utenti di prova nel laboratorio Rocky
- [ ] Verificare la chat tra i due utenti di prova
- [ ] Esaminare l'avvio ritardato di Community e la readiness end-to-end
- [x] Documentare l'installazione su Rocky e provare la reinstallazione nel laboratorio di sviluppo
- [x] Predisporre il riferimento di sviluppo cloud con Rocky Linux e Sametime 12.0.4
- [ ] Convalidare il tutorial in modo indipendente su `devlab01`
- [ ] Contrassegnare il traguardo v0.2.0 dopo il superamento del test funzionale

La migrazione MongoDB e la persistenza LDAP rientrano nella fase 2. Autenticazione, isolamento di rete e ulteriore hardening rientrano nella fase 3. I rischi critici possono richiedere interventi anticipati.

Vedere il [percorso formativo](docs/learning/README.it.md) e lo [stato dell'installazione](docs/installation/current-status.it.md).

<!-- ldap-user-bind-validated -->
- [x] Verificare il bind LDAP con entrambi gli utenti di prova

## Traguardo intermedio v0.1.1

L'infrastruttura di base è operativa. La fase 1 resta aperta. Per UserInfo, policy e chat, vedere il [backlog](BACKLOG.it.md). Entrambi i bind LDAP e Traefik/HTTPS sono stati verificati con esito positivo.

## Traguardo pre-cloud v0.1.2 – Baseline del laboratorio esplorativo

Preparato per la revisione: backup Git e migrazione sicura sulla cronologia pubblica, flusso di lavoro su più workstation, esperimento EXP-2026-001, rischi documentati relativi ad avvio/readiness e persistenza, nonché separazione degli ambienti di sviluppo e convalida. Il traguardo non crea risorse cloud. Commit e tag `v0.1.2` verranno creati soltanto dopo revisione e approvazione esplicita.

I punti ancora aperti per il riferimento di sviluppo cloud ora operativo sono descritti in [ADR-0001](docs/architecture/decisions/ADR-0001-separate-development-and-validation-environments.it.md).
