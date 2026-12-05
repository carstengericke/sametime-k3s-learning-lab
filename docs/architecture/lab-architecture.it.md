# Architettura del laboratorio

## Architettura runtime attuale

Ubuntu 26.04.1 LTS, x86_64, Intel i5-1235U, 6,9 GiB di RAM utilizzabile e 4 GiB di swap. K3s v1.37.2+k3s1, containerd 2.3.7-k3s1, Helm 3.22.1. Sametime 12.0.3 Chat-only a nodo singolo.

```text
Browser -> DNS/hosts -> K3s LoadBalancer :443 -> Traefik
  /         -> web:80 -> Web Pod:8080
  /stwebapi -> proxy:8080 -> Community
  Accesso web -> Auth -> Proxy -> Community -> OpenLDAP:1389
  Servizi Sametime -> MongoDB:27017
  Files -> PVC local-path
  MUX -> LoadBalancer separato :1533
```

Schema logico semplificato, senza l'elenco completo di servizi e porte. TLS termina all'Ingress. I dati MongoDB e LDAP sono ancora effimeri e il PVC MongoDB predisposto non è ancora collegato. L'hardening per la produzione e la conferma del supporto restano da effettuare.

## Ruoli degli ambienti

```text
Mac -> amministrazione, Git e Codex
  |
  +-> Hetzner Cloud -> riferimento di sviluppo pianificato (non ancora creato)
  |
  +-> devlab01 -> laboratorio Ubuntu esistente, mantenuto invariato per la convalida indipendente
```

La separazione pianificata è motivata in [ADR-0001](decisions/ADR-0001-separate-development-and-validation-environments.it.md). Tipo di VM, sistema operativo, supporto HCL e SSH per Codex restano aperti prima del provisioning.
