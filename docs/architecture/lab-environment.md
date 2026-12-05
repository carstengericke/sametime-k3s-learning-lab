# Lab-Umgebung

Stand: 2026-12-05

| Komponente | Konfiguration |
|---|---|
| Host | Ubuntu 26.04.1 LTS, Laptop, x86_64 |
| CPU | Intel Core i5-1235U, 12 logische CPUs |
| RAM | 6,9 GiB nutzbar, 4 GiB Swap |
| K3s | v1.37.2+k3s1, Single Node |
| Helm | 3.22.1 |
| Sametime | 12.0.3 Chat-only Single Node Managed Chart |
| MongoDB | Embedded 7.0.48, Replica Set rs0 |
| LDAP | Embedded OpenLDAP, Imageproblem offen |
| Ingress | K3s Traefik, Sametime-Ingress noch nginx-Klasse |
| Storage | local-path; zusätzliche Klasse local-path-retain |

Hostnamen, IP-Adressen und persönliche Daten werden für die spätere Veröffentlichung nicht benötigt. Die Umgebung ist eine Testkonfiguration, keine Dimensionierungsempfehlung.
