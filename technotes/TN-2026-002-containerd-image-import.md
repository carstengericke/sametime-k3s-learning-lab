# TN-2026-002 – Containerd Image Import

HCL-Images konnten mangels Registry-Zugang nicht gepullt werden. `sudo k3s ctr images import sametime_chatonly.tar` importierte 16 Images mit Tag 20250602-1757. `sudo k3s crictl images` bestätigte die Verfügbarkeit. Die HCL-Deployments mit IfNotPresent konnten die lokalen Images verwenden. Das ist ein getesteter Single-Node-Lab-Workaround, kein bestätigter HCL-Standardworkflow. Auf weiteren Nodes müssen Images ebenfalls verfügbar sein.
