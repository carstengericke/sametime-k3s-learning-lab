# Servizi Kubernetes

I Service forniscono indirizzi stabili anche quando cambiano i pod. ClusterIP è interno al cluster. Nel laboratorio K3s, LoadBalancer espone le porte 80 e 443 del nodo per Traefik e la porta 1533 per MUX. Per l'esercitazione eseguire `kubectl get svc -n sametime` e controllare gli EndpointSlice.
