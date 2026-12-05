# Ambiente di laboratorio

Aggiornato al 2026-12-05.

| Componente | Configurazione |
|---|---|
| Laboratorio attuale | Ubuntu 26.04.1 LTS, portatile `devlab01`, x86_64; invariato fino alla convalida indipendente del tutorial |
| Amministrazione | Mac; manutenzione del repository e Codex |
| Riferimento di sviluppo pianificato | Hetzner Cloud; non ancora predisposto, tipo di VM e OS aperti |
| CPU | Intel Core i5-1235U, 12 CPU logiche |
| RAM | 6,9 GiB utilizzabili, 4 GiB di swap |
| K3s | v1.37.2+k3s1, nodo singolo |
| Helm | 3.22.1 |
| Sametime | Chart gestito 12.0.3 Chat-only a nodo singolo |
| MongoDB | Integrato, 7.0.48, replica set rs0 |
| LDAP | OpenLDAP integrato, soluzione temporanea dell'immagine convalidata nel laboratorio; integrazione Helm stabile aperta |
| Ingress | Traefik in K3s, integrazione e HTTPS convalidate nel laboratorio |
| Archiviazione | local-path con classe aggiuntiva local-path-retain |

Nomi host, indirizzi IP e dati personali non sono necessari per la pubblicazione. Questa configurazione è destinata ai test e non costituisce una raccomandazione di dimensionamento.

Sviluppo e convalida indipendente sono separati secondo [ADR-0001](decisions/ADR-0001-separate-development-and-validation-environments.it.md). Prima del provisioning cloud occorre verificare supporto HCL e accesso di Codex tramite SSH.
