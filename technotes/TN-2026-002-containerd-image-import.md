# TN-2026-002 – Containerd Image Import

HCL-Images konnten mangels Registry-Zugang nicht gepullt werden. `sudo k3s ctr images import sametime_chatonly.tar` importierte 16 Images mit Tag 20250602-1757. `sudo k3s crictl images` bestätigte die Verfügbarkeit. Die HCL-Deployments mit IfNotPresent konnten die lokalen Images verwenden. Das ist ein getesteter Single-Node-Lab-Workaround, kein bestätigter HCL-Standardworkflow. Auf weiteren Nodes müssen Images ebenfalls verfügbar sein.

## Nachtrag – Rocky-Lab mit 12.0.4

Der Containerd-Import aus dem mitgelieferten `sametime_chatonly.tar` wurde im IONOS-Lab mit Sametime 12.0.4 erneut erfolgreich ausgeführt. Events bestätigten die lokale Verfügbarkeit des Sametime-Init-Images. Die MongoDB-Komponenten bezogen weitere Images aus ihrem Registry-Pfad. Siehe [TN-2026-018](TN-2026-018-sametime-12.0.4-chat-only-installation-and-startup.md).
