# Container Images und Registries

Ein Image enthält die Anwendung und ihre Laufzeitumgebung. Eine Registry stellt Images bereit. Repository und Tag identifizieren eine Version; ein Digest identifiziert einen konkreten Inhalt.

K3s verwendet containerd. Mit `sudo k3s crictl images` lassen sich lokal verfügbare Images anzeigen. Ein `crictl pull` lädt ein Image, ändert aber kein Deployment. `Always` löst bei jedem Containerstart eine Registry-Auflösung aus; `IfNotPresent` verwendet ein vorhandenes lokales Image.

## Übung
Vergleiche das im OpenLDAP-Deployment konfigurierte Image mit dem lokalen Imagebestand. Lade den getesteten Kandidaten `docker.io/bitnamilegacy/openldap:2.6.10` und beobachte, dass der bisherige Pod dadurch nicht repariert wird.

Das Legacy-Image ist nur ein Lab-Workaround; Wartung und Support sind nicht bestätigt.
