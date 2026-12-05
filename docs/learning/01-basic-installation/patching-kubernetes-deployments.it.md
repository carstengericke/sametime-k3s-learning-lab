# Applicare patch ai deployment Kubernetes

Una Strategic Merge Patch modifica campi specifici di un oggetto Kubernetes. I container vengono uniti in base al nome. Una modifica al template del pod avvia un rollout.

Dalla directory radice del repository:

```bash
kubectl patch deployment sametime-openldap -n sametime --type=strategic --patch-file config/kubernetes/patches/openldap-legacy-image.yaml --dry-run=server
kubectl patch deployment sametime-openldap -n sametime --type=strategic --patch-file config/kubernetes/patches/openldap-legacy-image.yaml
kubectl rollout status deployment/sametime-openldap -n sametime --timeout=120s
```

La simulazione verifica la richiesta API. La compatibilità applicativa va verificata a parte. La patch modifica lo stato effettivo del cluster e lascia invariata la configurazione della release Helm. Un aggiornamento successivo può sovrascriverla. Il post-renderer verrà trattato più avanti. Se OpenLDAP usa EmptyDir, il rollout può causare la perdita dei dati.
