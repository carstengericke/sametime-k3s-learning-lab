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
- [ ] Integrare Traefik e l'Ingress di Sametime
- [ ] Configurare HTTPS per il laboratorio
- [ ] Far accedere due utenti di prova e verificare la chat
- [ ] Documentare l'installazione con passaggi riproducibili
- [ ] Contrassegnare il traguardo v0.2.0 dopo il superamento del test funzionale

La migrazione MongoDB e la persistenza LDAP rientrano nella fase 2. Autenticazione, isolamento di rete e ulteriore hardening rientrano nella fase 3. I rischi critici possono richiedere interventi anticipati.

Vedere il [percorso formativo](docs/learning/README.it.md) e lo [stato dell'installazione](docs/installation/current-status.it.md).

<!-- ldap-user-bind-pending -->
- [ ] Verificare il bind LDAP con entrambi gli utenti di prova

## Traguardo intermedio v0.1.1

L'infrastruttura di base è operativa. La fase 1 resta aperta. Per UserInfo, policy e chat, vedere il [backlog](BACKLOG.it.md). Entrambi i bind LDAP e Traefik/HTTPS sono stati verificati con esito positivo.
