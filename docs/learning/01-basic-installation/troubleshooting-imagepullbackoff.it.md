# Diagnosticare ImagePullBackOff

`ImagePullBackOff` indica che, dopo un tentativo fallito, Kubernetes riprova a scaricare l'immagine con tempi di attesa crescenti.

```bash
kubectl get pods -n sametime
kubectl describe pod -n sametime <podname>
sudo k3s crictl images
```

Usare gli eventi per distinguere immagini mancanti, problemi di autenticazione al registry ed errori di rete. Nel laboratorio `bitnami/openldap:latest` non era disponibile. È stato possibile scaricare un tag alternativo specifico. L'immagine in uso è cambiata solo dopo l'applicazione della patch al deployment.

Vedere la [nota tecnica](../../../technotes/TN-2026-003-openldap-image-unavailable.it.md).
