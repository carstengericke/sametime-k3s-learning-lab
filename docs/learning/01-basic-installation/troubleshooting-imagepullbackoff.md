# ImagePullBackOff untersuchen

`ImagePullBackOff` bedeutet, dass Kubernetes nach einem fehlgeschlagenen Image-Pull mit zunehmender Wartezeit erneut versucht, das Image zu beziehen.

```bash
kubectl get pods -n sametime
kubectl describe pod -n sametime <podname>
sudo k3s crictl images
```

Unterscheide fehlende Images, Registry-Authentifizierung und Netzwerkfehler anhand der Events. Im Lab war `bitnami/openldap:latest` nicht verfügbar. Ein alternativer konkreter Tag ließ sich laden. Erst ein Deployment-Patch änderte das verwendete Image.

Siehe [Technote](../../../technotes/TN-2026-003-openldap-image-unavailable.md).
