# Lab-Umgebung

Stand: 2026-12-05

| Komponente | Konfiguration |
|---|---|
| Aktuelles Lab | Ubuntu 26.04.1 LTS, Laptop `devlab01`, x86_64; bis zur unabhängigen Tutorialvalidierung unverändert |
| Administration | Mac; Repository-Pflege und Codex |
| Geplante Entwicklungsreferenz | Hetzner Cloud; noch nicht bereitgestellt, VM-Typ und OS offen |
| CPU | Intel Core i5-1235U, 12 logische CPUs |
| RAM | 6,9 GiB nutzbar, 4 GiB Swap |
| K3s | v1.37.2+k3s1, Single Node |
| Helm | 3.22.1 |
| Sametime | 12.0.3 Chat-only Single Node Managed Chart |
| MongoDB | Embedded 7.0.48, Replica Set rs0 |
| LDAP | Embedded OpenLDAP, Lab-Image-Workaround validiert; dauerhafte Helm-Integration offen |
| Ingress | K3s Traefik, Integration und HTTPS im Lab validiert |
| Storage | local-path; zusätzliche Klasse local-path-retain |

Hostnamen, IP-Adressen und persönliche Daten werden für die spätere Veröffentlichung nicht benötigt. Die Umgebung ist eine Testkonfiguration, keine Dimensionierungsempfehlung.

Entwicklung und unabhängige Validierung werden gemäß [ADR-0001](decisions/ADR-0001-separate-development-and-validation-environments.md) getrennt. HCL-Supportfähigkeit und Codex-Zugriff über SSH sind vor einer Cloud-Bereitstellung zu prüfen.
