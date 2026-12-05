# Backlog

Aggiornato al 2026-12-05. La fase 1 si concluderà dopo il superamento del test della chat.

| ID | Attività | Fase | Stato |
|---|---|---|---|
| BL-001 | Esaminare la configurazione UserInfo e la risoluzione nella directory | 1 | Aperta; login successivo riuscito, causa precedente non chiarita |
| BL-002 | Verificare le policy e l'associazione degli utenti. Causa da confermare | 1 | Aperta |
| BL-003 | Convalidare l'accesso dal client web e la chat tra due utenti | 1 | Aperta |
| BL-004 | Integrare stabilmente la patch OpenLDAP in Helm | 2/4 | Aperta |
| BL-005 | Migrare MongoDB su un PVC | 2 | Aperta |
| BL-006 | Verificare il ripristino di MongoDB con una prova pratica | 2 | Aperta |
| BL-007 | Convalidare persistenza e ripristino di OpenLDAP | 2 | Aperta |
| BL-008 | Esaminare il profilo AppArmor e il blocco dei segnali | 3 | Aperta |
| BL-009 | Ruotare i Secret e le credenziali esposte | 3 | Aperta |
| BL-010 | Predisporre una CA propria e la gestione dei certificati | 3 | Aperta |
| BL-011 | Configurare NetworkPolicy e autenticazione MongoDB | 3 | Aperta |
| BL-012 | Valutare la sicurezza di Traefik e la compatibilità con NGINX | 3 | Aperta |
| BL-013 | Ottimizzare l'uso delle risorse | 4 | Aperta |
| BL-014 | Rendere riproducibili i deployment Helm | 4 | Aperta |
| BL-015 | Aggiornare alla versione 12.0.4 | 4 | Aperta |
| BL-016 | Completare la migrazione GitHub di base verificando la cronologia Git | Trasversale | Completata; controllo pre-push sempre obbligatorio |
| BL-017 | Valutare l'idoneità alla produzione e il supporto HCL | 5 | Aperta |
| BL-018 | Esaminare causa dell'avvio di Community, readiness del Proxy e stato HTTP | 1/4 | Aperta |
| BL-019 | Chiarire VM Hetzner, OS, supporto HCL e SSH per Codex prima del provisioning | Trasversale | Aperta; nessuna risorsa cloud creata |
| BL-020 | Convalidare il tutorial in modo indipendente su `devlab01` invariato | 1/4 | Aperta |

## BL-008 – Sottoattività

Completati lo studio delle basi e la ricognizione in sola lettura. Restano da esaminare RuntimeDefault e la sovrapposizione dei profili, SIGTERM e SIGURG, ptrace, la riproduzione indipendente, i profili mirati, le misure correttive e i test di sicurezza positivi e negativi. Questa attività non prevede modifiche al cluster in esercizio.

## Blocchi pre-cloud

BL-019 deve essere affrontata prima di qualsiasi provisioning cloud. Il provisioning non fa parte del traguardo v0.1.2. Per i test di persistenza valgono BL-005, BL-006 e BL-007; né il riavvio forzato di K3s né un riavvio dell'host costituiscono finora una prova di persistenza.
