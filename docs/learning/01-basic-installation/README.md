# 01 – Basic Installation

Ziel: zwei Testbenutzer können chatten.

Lerninhalte: Ubuntu, K3s Single Node, kubectl, Helm, Namespaces, Deployments, Pods, Init-Container, Images und Registries, containerd, Logs und Events, Services, PVC-Grundlagen, Embedded MongoDB und LDAP, Files/ClamAV, Traefik und einfaches HTTPS.

Praktische Übungen: Chart rendern, ImagePullBackOff diagnostizieren, Init-Container untersuchen, fehlenden PVC bereitstellen, Ingress und Testbenutzer konfigurieren.

Validierung: Pods Ready, Webclient erreichbar, Anmeldung und Chat erfolgreich. Siehe [aktueller Stand](../../installation/current-status.md).

<!-- image-learning-links -->
## Übungen zu Container Images
- [Container Images und Registries](container-images-and-registries.md)
- [ImagePullBackOff](troubleshooting-imagepullbackoff.md)
- [Deployments patchen](patching-kubernetes-deployments.md)

## Weitere Übungen

- [kubernetes-services](kubernetes-services.md)
- [kubernetes-ingress](kubernetes-ingress.md)
- [traefik-ingress-controller](traefik-ingress-controller.md)
- [dns-and-hostname-resolution](dns-and-hostname-resolution.md)
- [tls-certificates-and-secrets](tls-certificates-and-secrets.md)
- [ldap-authentication](ldap-authentication.md)
- [troubleshooting-sametime-login](troubleshooting-sametime-login.md)
- [EXP-2026-001 – Start und Login-Bereitschaft](../../../experiments/EXP-2026-001-sametime-startup-and-login-readiness.md)
- [TN-2026-014 – Temporäre Login-Fehler nach Sametime-Start](../../../technotes/TN-2026-014-temporary-login-failures-after-sametime-startup.md)
