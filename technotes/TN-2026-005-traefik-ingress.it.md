# TN-2026-005 – Ingress con Traefik

All'inizio, web e proxy facevano riferimento a nginx, mentre l'unico controller installato era Traefik. Il Secret TLS mancava. Fuori dal repository è stato creato un certificato autofirmato RSA a 2048 bit con SAN DNS e validità di 365 giorni. Il comando `kubectl create secret tls tls-secret -n sametime --cert=tls.crt --key=tls.key` lo ha reso disponibile.

Patch applicata: `kubectl patch ingress web proxy -n sametime --type=merge --patch-file config/kubernetes/patches/ingress-traefik.yaml`. Entrambi gli indirizzi Ingress sono stati assegnati. HTTP reindirizzava a HTTPS e una richiesta HTTPS su `/` veniva reindirizzata a `/chat/`. curl con `--cacert` ha verificato TLS. `/stwebapi/` ha restituito 400 quando la richiesta API era incompleta. Il browser ha mostrato la pagina di accesso e le richieste di accesso hanno raggiunto Community.

Le annotazioni NGINX sono rimaste nel manifest senza essere adattate. Caricamento dei file, WebSocket, accesso completo e chat restano da verificare. Helm può sovrascrivere la patch. Gli avvisi Traefik sulla strategia degli alias degli header e sui percorsi codificati restano nel backlog di sicurezza.

## Aggiornamento – laboratorio Rocky con 12.0.4

Nel laboratorio Rocky con Sametime 12.0.4, i valori del chart hanno prodotto entrambi gli Ingress con classe `traefik`, rendendo superflua la patch usata su Ubuntu. `tls-secret` è stato creato di nuovo separatamente. Il login web è stato confermato attraverso il Traefik di K3s. Vedere [TN-2026-016](TN-2026-016-sametime-12.0.4-use-existing-traefik.it.md).
