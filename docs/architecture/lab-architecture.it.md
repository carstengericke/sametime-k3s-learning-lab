# Architettura del laboratorio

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
