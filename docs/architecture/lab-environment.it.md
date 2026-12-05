# Ambiente di laboratorio

Aggiornato al 2026-12-05.

| Componente | Configurazione |
|---|---|
| Host | Ubuntu 26.04.1 LTS, portatile, x86_64 |
| CPU | Intel Core i5-1235U, 12 CPU logiche |
| RAM | 6,9 GiB utilizzabili, 4 GiB di swap |
| K3s | v1.37.2+k3s1, nodo singolo |
| Helm | 3.22.1 |
| Sametime | Chart gestito 12.0.3 Chat-only a nodo singolo |
| MongoDB | Integrato, 7.0.48, replica set rs0 |
| LDAP | OpenLDAP integrato, problema dell'immagine ancora aperto |
| Ingress | Traefik in K3s, Ingress di Sametime ancora con classe nginx |
| Archiviazione | local-path con classe aggiuntiva local-path-retain |

Nomi host, indirizzi IP e dati personali non sono necessari per la pubblicazione. Questa configurazione è destinata ai test e non costituisce una raccomandazione di dimensionamento.
