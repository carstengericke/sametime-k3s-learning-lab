# Backlog

Aggiornato al 2026-12-05. Tutte le attività elencate sono aperte. La fase 1 si concluderà dopo il superamento del test della chat.

| ID | Attività | Fase |
|---|---|---|
| BL-001 | Esaminare la configurazione UserInfo e la risoluzione nella directory | 1 |
| BL-002 | Verificare le policy e l'associazione degli utenti. Causa da confermare | 1 |
| BL-003 | Convalidare l'accesso dal client web e la chat tra due utenti | 1 |
| BL-004 | Integrare stabilmente la patch OpenLDAP in Helm | 2/4 |
| BL-005 | Migrare MongoDB su un PVC | 2 |
| BL-006 | Verificare il ripristino di MongoDB con una prova pratica | 2 |
| BL-007 | Rendere persistenti i dati OpenLDAP | 2 |
| BL-008 | Esaminare il profilo AppArmor e il blocco dei segnali | 3 |
| BL-009 | Ruotare i Secret e le credenziali esposte | 3 |
| BL-010 | Predisporre una CA propria e la gestione dei certificati | 3 |
| BL-011 | Configurare NetworkPolicy e autenticazione MongoDB | 3 |
| BL-012 | Valutare la sicurezza di Traefik e la compatibilità con NGINX | 3 |
| BL-013 | Ottimizzare l'uso delle risorse | 4 |
| BL-014 | Rendere riproducibili i deployment Helm | 4 |
| BL-015 | Aggiornare alla versione 12.0.4 | 4 |
| BL-016 | Pubblicare su GitHub verificando anche la cronologia Git | Trasversale |
| BL-017 | Valutare l'idoneità alla produzione e il supporto HCL | 5 |

## BL-008 – Sottoattività

Completati lo studio delle basi e la ricognizione in sola lettura. Restano da esaminare RuntimeDefault e la sovrapposizione dei profili, SIGTERM e SIGURG, ptrace, la riproduzione indipendente, i profili mirati, le misure correttive e i test di sicurezza positivi e negativi. Questa attività non prevede modifiche al cluster in esercizio.
