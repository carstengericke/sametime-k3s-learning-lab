# Rocky Linux 9 bei IONOS bereitstellen

Dieser Ablauf endet bei einer erreichbaren Rocky-Linux-9-VM. K3s, Helm und Sametime folgen in der [providerunabhängigen Rocky-Anleitung](sametime-12.0.4-rocky9.md). Die Befehle auf dieser Seite laufen auf dem Mac im Repository. Lade vorher deine lokale IONOS-Konfiguration und halte das SSH-Schlüsselpaar `~/.ssh/id_ed25519` bereit.

## 1. VDC und Lab-LAN auswählen

```bash
ionosctl datacenter list --cols DatacenterId,Name,Location
```

Wähle die ID des für das Lab vorgesehenen VDC am Standort `de/txl`. Falls bereits ein dediziertes öffentliches Lab-LAN vorhanden ist, ermittle seine ID. Eine leere Eingabe für die LAN-ID bedeutet, dass das Skript beim Provisionieren ein neues Lab-LAN anlegt.

```bash
printf 'IONOS-VDC-ID: '
IFS= read -r LAB_VDC_ID
export LAB_VDC_ID

ionosctl lan list --datacenter-id "$LAB_VDC_ID" --cols LanId,Name,Public,State
printf 'ID des vorhandenen sametime-lab-public LANs (leer für ein neues LAN): '
IFS= read -r LAB_EXISTING_LAN_ID
export LAB_EXISTING_LAN_ID LAB_IPV4_MODE=dhcp

bash scripts/installation/ionos-rocky9-k3s.sh plan --with-https
```

Prüfe im Plan den Ziel-VDC, den Memory Cube M mit Rocky Linux 9 und das dedizierte Lab-LAN. Bei Wiederverwendung muss das LAN ausschließlich fürs Lab vorgesehen sein.

## 2. VM mit SSH und HTTPS für die eigene IP bereitstellen

```bash
ADMIN_IPV4="$(curl -4fsS https://api.ipify.org)" &&
bash scripts/installation/ionos-rocky9-k3s.sh provision \
  "$ADMIN_IPV4" "$HOME/.ssh/id_ed25519.pub" --apply --with-https
```

Der Befehl erzeugt kostenpflichtige Ressourcen. Er öffnet auf der Lab-NIC eingehend TCP 22 und 443 ausschließlich von der ermittelten IPv4. Verwende den Mac und die Netzverbindung, von denen aus du später zugreifst. Das Skript gibt am Ende die neue öffentliche VM-IP aus. Bei einem Teilfehler zuerst prüfen, welche Lab-Ressourcen bereits existieren.

## 3. SSH prüfen und an das Rocky-Tutorial übergeben

Lies in der **IONOS-Remote-Konsole** den Fingerabdruck der neuen VM mit `ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub` aus. Vergleiche ihn beim ersten SSH-Kontakt. Bei einer wiederverwendeten Adresse mit geändertem Hostschlüssel erst die neue Identität in der Remote-Konsole verifizieren.

```bash
printf 'Neue öffentliche Rocky-IPv4: '
IFS= read -r ROCKY_ADRESSE
export ROCKY_ADRESSE

ssh -i "$HOME/.ssh/id_ed25519" -o IdentitiesOnly=yes "root@$ROCKY_ADRESSE" \
  'grep "^PRETTY_NAME=" /etc/os-release && getenforce'
```

Wenn Rocky Linux 9 und `Enforcing` angezeigt werden, geht es **in derselben Mac-Shell** bei [Schritt 1 des Rocky-Tutorials](sametime-12.0.4-rocky9.md#1-skripte-auf-rocky-bereitstellen) weiter. Das Tutorial übernimmt die exportierte `ROCKY_ADRESSE`.

## Nach einem abgelehnten IPv4-Antrag fortsetzen

Wenn eine statische IPv4-Reservierung wegen des persönlichen Limits abgelehnt wurde, kann das Lab-LAN bereits existieren. Prüfe, dass die VM noch fehlt und das LAN ausschließlich zum Lab gehört. Verwende seine ID in Schritt 1 und fahre mit `LAB_IPV4_MODE=dhcp` fort. DHCP überspringt die statische Reservierung. Die Adresse kann sich bei einer Deallokation oder nach Entfernen der Netzwerkschnittstelle ändern. [TN-2026-017](../../technotes/TN-2026-017-ionos-provisioning-and-rocky-k3s.md) · [IONOS IPv4](https://docs.ionos.com/cloud/network-services/vdc-networking/ip-address/ipv4/overview)
