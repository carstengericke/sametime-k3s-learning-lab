# TN-2026-005 – Traefik Ingress

Ausgangslage: web und proxy referenzierten nginx, installiert war nur Traefik. TLS-Secret fehlte. Ein selbstsigniertes RSA-2048-Zertifikat mit DNS-SAN und 365 Tagen Laufzeit wurde außerhalb des Repository erstellt. `kubectl create secret tls tls-secret -n sametime --cert=tls.crt --key=tls.key` stellte es bereit.

Patch: `kubectl patch ingress web proxy -n sametime --type=merge --patch-file config/kubernetes/patches/ingress-traefik.yaml`. Beide Ingress-Adressen wurden gesetzt. HTTP leitete auf HTTPS weiter; HTTPS auf `/` leitete nach `/chat/` weiter; curl mit --cacert validierte TLS. `/stwebapi/` lieferte 400 ohne vollständige API-Anfrage. Browser zeigte Login. Login-Requests erreichten Community.

NGINX-Annotations wurden nicht umgesetzt oder entfernt. Uploads, WebSockets, vollständige Anmeldung und Chat sind nicht validiert. Helm kann den Patch überschreiben. Traefik-Warnungen zur Header-Alias-Strategie und kodierten Pfaden bleiben im Security-Backlog.
