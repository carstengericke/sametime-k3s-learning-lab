# Kubernetes Deployments patchen

Ein Strategic Merge Patch ändert gezielt Felder eines Kubernetes-Objekts. Container werden anhand ihres Namens zusammengeführt. Eine Änderung am Pod-Template löst einen Rollout aus.

Aus dem Repository-Stammverzeichnis:

```bash
kubectl patch deployment sametime-openldap -n sametime --type=strategic --patch-file config/kubernetes/patches/openldap-legacy-image.yaml --dry-run=server
kubectl patch deployment sametime-openldap -n sametime --type=strategic --patch-file config/kubernetes/patches/openldap-legacy-image.yaml
kubectl rollout status deployment/sametime-openldap -n sametime --timeout=120s
```

Ein Dry Run prüft die API-Anfrage, nicht die Anwendungskompatibilität. Der Patch ändert den Live-Zustand, nicht die Helm-Release-Konfiguration. Ein späteres Upgrade kann ihn überschreiben. Ein Post-Renderer ist ein späteres Lernziel. Bei OpenLDAP mit EmptyDir kann ein Rollout Daten verlieren.
