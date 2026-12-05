# 01 – Installazione di base

Obiettivo: due utenti di prova riescono a chattare.

Contenuti: Ubuntu, K3s a nodo singolo, kubectl, Helm, namespace, deployment, pod, container di inizializzazione, immagini e registry, containerd, log ed eventi, servizi, nozioni di base sui PVC, MongoDB e LDAP integrati, Files/ClamAV, Traefik e HTTPS di base.

Esercitazioni: generare i manifest dal chart, diagnosticare ImagePullBackOff, esaminare i container di inizializzazione, predisporre un PVC mancante e configurare Ingress e utenti di prova.

Convalida: pod in stato Ready, client web raggiungibile, accesso e chat riusciti. Vedere lo [stato attuale](../../installation/current-status.it.md).

<!-- image-learning-links -->
## Esercitazioni sulle immagini dei container

- [Immagini dei container e registry](container-images-and-registries.it.md)
- [ImagePullBackOff](troubleshooting-imagepullbackoff.it.md)
- [Applicare patch ai deployment](patching-kubernetes-deployments.it.md)

## Altre esercitazioni

- [Servizi Kubernetes](kubernetes-services.it.md)
- [Ingress Kubernetes](kubernetes-ingress.it.md)
- [Controller Ingress Traefik](traefik-ingress-controller.it.md)
- [DNS e risoluzione dei nomi host](dns-and-hostname-resolution.it.md)
- [Certificati TLS e Secret](tls-certificates-and-secrets.it.md)
- [Autenticazione LDAP](ldap-authentication.it.md)
- [Diagnosi dei problemi di accesso a Sametime](troubleshooting-sametime-login.it.md)
- [EXP-2026-001 – Avvio e disponibilità del login](../../../experiments/EXP-2026-001-sametime-startup-and-login-readiness.it.md)
- [TN-2026-014 – Errori di accesso temporanei dopo l'avvio di Sametime](../../../technotes/TN-2026-014-temporary-login-failures-after-sametime-startup.it.md)
