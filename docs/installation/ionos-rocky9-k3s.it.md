# Predisporre Rocky Linux 9 su IONOS

Questa procedura termina con una VM Rocky Linux 9 raggiungibile. K3s, Helm e Sametime si installano con la [guida Rocky indipendente dal provider](sametime-12.0.4-rocky9.it.md). Eseguire i comandi di questa pagina sul Mac, dal repository. Caricare prima la configurazione IONOS locale e preparare la coppia di chiavi SSH `~/.ssh/id_ed25519`.

## 1. Scegliere VDC e LAN del laboratorio

```bash
ionosctl datacenter list --cols DatacenterId,Name,Location
```

Scegliere l'ID del VDC destinato al laboratorio nella sede `de/txl`. Se esiste già una LAN pubblica dedicata al laboratorio, identificarne l'ID. Lasciare vuoto l'ID della LAN per crearne una nuova durante il provisioning.

```bash
printf 'ID VDC IONOS: '
IFS= read -r LAB_VDC_ID
export LAB_VDC_ID

ionosctl lan list --datacenter-id "$LAB_VDC_ID" --cols LanId,Name,Public,State
printf 'ID della LAN sametime-lab-public esistente (vuoto per una nuova LAN): '
IFS= read -r LAB_EXISTING_LAN_ID
export LAB_EXISTING_LAN_ID LAB_IPV4_MODE=dhcp

bash scripts/installation/ionos-rocky9-k3s.sh plan --with-https
```

Verificare nel piano il VDC, il Memory Cube M con Rocky Linux 9 e la LAN dedicata. Se la LAN viene riutilizzata, deve essere riservata al laboratorio.

## 2. Predisporre la VM con SSH e HTTPS dal proprio IP

```bash
ADMIN_IPV4="$(curl -4fsS https://api.ipify.org)" &&
bash scripts/installation/ionos-rocky9-k3s.sh provision \
  "$ADMIN_IPV4" "$HOME/.ssh/id_ed25519.pub" --apply --with-https
```

Il comando crea risorse a pagamento. Apre TCP 22 e 443 in ingresso sulla NIC del laboratorio solo dall'IPv4 rilevato. Usare il Mac e la connessione da cui si accederà alla VM. Lo script mostra il nuovo IPv4 pubblico alla fine. In caso di errore parziale, verificare prima quali risorse del laboratorio esistono già.

## 3. Verificare SSH e passare al tutorial Rocky

Nella **console remota IONOS**, leggere l'impronta della nuova VM con `ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub` e confrontarla al primo accesso SSH. Se l'indirizzo viene riutilizzato e la chiave host cambia, verificare prima la nuova identità nella console remota.

```bash
printf 'Nuovo IPv4 pubblico di Rocky: '
IFS= read -r ROCKY_ADRESSE
export ROCKY_ADRESSE

ssh -i "$HOME/.ssh/id_ed25519" -o IdentitiesOnly=yes "root@$ROCKY_ADRESSE" \
  'grep "^PRETTY_NAME=" /etc/os-release && getenforce'
```

Se il comando mostra Rocky Linux 9 e `Enforcing`, proseguire **nella stessa shell del Mac** dal [passaggio 1 del tutorial Rocky](sametime-12.0.4-rocky9.it.md#1-copiare-gli-script-su-rocky). Il tutorial usa la variabile `ROCKY_ADRESSE` esportata.

## Riprendere dopo una prenotazione IPv4 rifiutata

Se la prenotazione IPv4 statica è stata rifiutata per il limite personale, la LAN dedicata potrebbe già esistere. Verificare che la VM sia ancora assente e che la LAN sia riservata al laboratorio. Usare il suo ID nel passaggio 1 e proseguire con `LAB_IPV4_MODE=dhcp`. DHCP evita la prenotazione statica. L'indirizzo può cambiare alla deallocazione della VM o alla rimozione dell'interfaccia. [TN-2026-017](../../technotes/TN-2026-017-ionos-provisioning-and-rocky-k3s.it.md) · [IPv4 IONOS](https://docs.ionos.com/cloud/network-services/vdc-networking/ip-address/ipv4/overview)
