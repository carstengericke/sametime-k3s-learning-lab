# TN-2026-019 – Externer HTTPS-Zugriff auf das Schulungslab

Status: Direkter HTTPS-Zugriff und Weblogin von einer freigegebenen Quell-IP am 2026-12-05 bestätigt.

## Ausgangslage

Die Schulungs-VM hat eine dynamische öffentliche IPv4 auf einem eigenen IONOS-LAN. `web` und `proxy` verwenden den vorhandenen K3s-Traefik. Das Lab verwendet ein selbstsigniertes Zertifikat mit dem DNS-Namen des Sametime-Ingresses im SAN. Der erste Weblogin erfolgte über einen SSH-Tunnel.

## Direkter Zugriff

1. Den Lab-FQDN auf dem Mac in `/etc/hosts` auf die öffentliche IPv4 der VM setzen. Bei einer DHCP-Adressänderung den Eintrag prüfen.
2. Die öffentliche Quell-IP am Mac ermitteln, der den Webzugriff ausführt. Eine Abfrage auf der VM liefert deren eigene öffentliche Adresse.
3. Die Netzwerkschnittstelle im richtigen IONOS-Rechenzentrum und für die richtige VM anhand von Name, LAN und IP prüfen. Auf dieser Schnittstelle eingehend TCP 443 nur für die ermittelte Quell-IP freigeben. SSH bleibt separat auf die Admin-Quelle beschränkt.
4. Vom Mac TCP 443 prüfen und anschließend im Browser den Lab-FQDN aufrufen. Nach der Freigabe funktionierten TCP-Verbindung und Anmeldung mit einem LDAP-Testbenutzer ohne Tunnel.

## Grenzen und Rückbau

Validiert wurde der Zugriff von einer freigegebenen IPv4 mit lokaler Namensauflösung. Öffentlicher DNS, eine weltweite HTTPS-Freigabe, ein öffentlich vertrauenswürdiges Zertifikat und Zwei-Benutzer-Chat wurden in diesem Lauf nicht validiert. Die Freigabe weiterer Quellen erfordert eine Entscheidung über Zugangsschutz, Zertifikat und Rotation bereits offengelegter Zugangsdaten.

Beim geplanten Rückbau die Lab-VM samt Speicher, das eigens angelegte LAN und den lokalen Hosts-Eintrag entfernen. Die Firewallregel gehört zur Lab-Netzwerkschnittstelle. Für diesen Lauf wurde kein separater IP-Block reserviert. Der vollständige Rückbau steht aus. Siehe [IONOS-Provisionierung](../docs/installation/ionos-rocky9-k3s.md).
