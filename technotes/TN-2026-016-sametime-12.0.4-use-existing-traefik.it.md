# TN-2026-016 – Preparare Sametime 12.0.4 usando il Traefik di K3s

Stato: classe Ingress e login web convalidati il 2026-12-05.

## Ambiente

Rocky Linux 9.8, K3s a nodo singolo con Traefik in esecuzione e HCL Sametime 12.0.4 Chat-only a nodo singolo senza monitoraggio.

## Due domande nello script di preparazione

La prima domanda determina se Sametime distribuisce un proprio controller Traefik. La seconda determina quale classe Ingress devono usare le risorse Sametime.

| Domanda | Risposta | Effetto |
|---|---|---|
| `Enable embedded traefik ingress controller (Y/N)? [Y]` | `N` | Disattivare il controller integrato. |
| `Override ingressClassName [traefik] (Y/N)?` | `N` | Mantenere il nome di classe proposto, `traefik`. |

Queste risposte valgono per un cluster con Traefik già in esecuzione e classe `traefik`. Se il nome è diverso, verificare la classe effettiva con `k3s kubectl get ingressclass` e adeguare la seconda risposta.

## Osservazione e convalida

`prepareDeployment.sh` ha completato la procedura con entrambe le risposte e ha generato `custom-values.yaml`. L'output ha inoltre segnalato modifiche ai template dei Secret nella directory estratta `helm/`. L'esempio di installazione mostrato si riferisce al pacchetto Premium a nodo singolo. Per questo laboratorio è previsto il chart Chat-only a nodo singolo.

Il pacchetto del chart Chat-only a nodo singolo è stato installato con i valori generati. Entrambi gli Ingress di Sametime usavano `traefik`, sia nel manifest generato sia nel cluster. Il Secret `tls-secret` è stato creato separatamente. Un utente LDAP di prova ha effettuato l'accesso via HTTPS attraverso il Traefik di K3s, prima tramite tunnel e poi con una regola firewall limitata all'IP di origine. La corrispondenza tra i template modificati dallo script nella directory estratta `helm/` e quelli nel pacchetto del chart non è stata verificata separatamente. Vedere [avvio](TN-2026-018-sametime-12.0.4-chat-only-installation-and-startup.it.md) e [accesso HTTPS](TN-2026-019-external-https-access-to-the-training-lab.it.md).

Tenere fuori dal repository i valori generati, i template dei Secret, le chiavi e i manifest generati. Vedere la [guida al laboratorio Rocky](../docs/installation/sametime-12.0.4-rocky9.it.md).
