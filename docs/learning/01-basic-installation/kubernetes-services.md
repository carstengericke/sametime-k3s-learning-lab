# Kubernetes Services

Services bieten stabile Adressen für wechselnde Pods. ClusterIP ist intern; LoadBalancer stellt im K3s-Lab Node-Ports 80/443 für Traefik und 1533 für MUX bereit. Übung: kubectl get svc -n sametime; EndpointSlices prüfen.
