# Lab-Architektur

## Aktuelle Laufzeitarchitektur

Ubuntu 26.04.1 LTS, x86_64, Intel i5-1235U, 6,9 GiB nutzbarer RAM, 4 GiB Swap. K3s v1.37.2+k3s1, containerd 2.3.7-k3s1, Helm 3.22.1. Sametime 12.0.3 Chat-only Single Node.

```text
Browser -> DNS/hosts -> K3s LoadBalancer :443 -> Traefik
  /         -> web:80 -> Web Pod:8080
  /stwebapi -> proxy:8080 -> Community
  Web-Anmeldung -> Auth -> Proxy -> Community -> OpenLDAP:1389
  Sametime-Dienste -> MongoDB:27017
  Files -> local-path PVC
  MUX -> separater LoadBalancer :1533
```

Vereinfachte logische Darstellung, keine vollständige Service- oder Port-Matrix. TLS endet am Ingress. MongoDB und LDAP noch flüchtig; vorbereiteter MongoDB-PVC noch nicht eingebunden. Keine Produktionshärtung oder Supportfreigabe.

## Umgebungsrollen

```text
Mac -> Administration, Git und Codex
  |
  +-> Hetzner Cloud -> geplante Entwicklungsreferenz (noch nicht erstellt)
  |
  +-> devlab01 -> bestehendes Ubuntu-Lab, für unabhängige Validierung eingefroren
```

Die geplante Trennung ist in [ADR-0001](decisions/ADR-0001-separate-development-and-validation-environments.md) begründet. VM-Typ, Betriebssystem, HCL-Supportfähigkeit und Codex-SSH sind vor der Bereitstellung offen.
