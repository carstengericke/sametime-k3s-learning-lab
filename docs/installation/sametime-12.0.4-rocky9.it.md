# Installare Sametime 12.0.4 su Rocky Linux 9

La procedura parte da un sistema Rocky Linux 9 x86_64 appena predisposto e installa K3s, Helm e Sametime Chat-only a nodo singolo. Occorrono accesso root, connessione Internet in uscita, un FQDN di laboratorio e il pacchetto HCL autorizzato `Sametime_12.0.4.zip`. I comandi valgono per un host o una VM Rocky. Il nodo K3s usa le reti predefinite `10.42.0.0/16` e `10.43.0.0/16`. Usare un sistema di prova dedicato, senza sovrapposizioni di rete e con SELinux in modalità `Enforcing`.

## 1. Copiare gli script su Rocky

**Tramite SSH.** Eseguire dal repository sul proprio computer. Se `ROCKY_ADRESSE` non è già impostata, il blocco chiede l'IPv4 o il nome host. Prima di accettare la chiave, confrontarla con la console del sistema Rocky.

```bash
if [ -z "${ROCKY_ADRESSE:-}" ]; then
  printf 'Indirizzo Rocky: '
  IFS= read -r ROCKY_ADRESSE
fi
ROCKY_SSH="root@$ROCKY_ADRESSE"

ssh "$ROCKY_SSH" 'install -d -m 0700 /root/sametime-setup' &&
scp scripts/installation/{rocky9-k3s-prerequisites,setup-sametime,sametime-policy-selinux-renderer}.sh \
  config/kubernetes/sametime-files-pvc.yaml "$ROCKY_SSH:/root/sametime-setup/" &&
ssh "$ROCKY_SSH"
```

**Dalla console locale.** Se il repository è già su Rocky, eseguire lì:

```bash
sudo install -d -m 0700 /root/sametime-setup &&
sudo install -m 0700 scripts/installation/{rocky9-k3s-prerequisites,setup-sametime,sametime-policy-selinux-renderer}.sh /root/sametime-setup/ &&
sudo install -m 0600 config/kubernetes/sametime-files-pvc.yaml /root/sametime-setup/ &&
sudo -i
```

## 2. Installare K3s e Helm

**Su Rocky come root:**

```bash
cd /root/sametime-setup
getenforce
bash ./rocky9-k3s-prerequisites.sh install 'v1.37.2+k3s1'
```

`getenforce` deve mostrare `Enforcing`. Lo script installa K3s con supporto SELinux e Helm 3.22.1 con verifica SHA256. Attendere lo stato `Ready` del nodo, il rollout riuscito di CoreDNS e l'output della versione Helm. Traefik può essere ancora in avvio.

## 3. Preparare namespace, PVC di Files e TLS

**Su Rocky come root.** Sostituire il FQDN di esempio e usare lo stesso nome nel dialogo HCL e nel browser.

```bash
cd /root/sametime-setup
LAB_FQDN='sametime.lab.example'

bash ./setup-sametime.sh prepare-cluster "$LAB_FQDN" ./sametime-files-pvc.yaml &&
bash ./setup-sametime.sh init
```

Il comando crea se necessario il namespace `sametime`, il PVC di Files e il Secret autofirmato `tls-secret`. Il PVC può rimanere `Pending` finché un pod non lo usa.

Collocare lo ZIP già scaricato in `/opt/hcl/sametime/Sametime_12.0.4.zip`. Per scaricarlo direttamente su Rocky, entrare prima nella directory di destinazione con `cd /opt/hcl/sametime`. Se lo ZIP si trova sul proprio computer, dopo il passaggio 3 si può trasferire da una **shell locale**:

```bash
scp /percorso/Sametime_12.0.4.zip "$ROCKY_SSH:/opt/hcl/sametime/"
```

## 4. Preparare Sametime e importare le immagini

**Su Rocky come root:**

```bash
cd /root/sametime-setup
bash ./setup-sametime.sh unpack Sametime_12.0.4.zip &&
bash ./setup-sametime.sh prepare &&
bash ./setup-sametime.sh import-images
```

Nel dialogo HCL inserire il FQDN del passaggio 3. Abilitare MongoDB e OpenLDAP integrati, lasciare LTPA disattivato e indicare un indirizzo email amministrativo di laboratorio. Lasciare vuoto il campo JWT per generare un nuovo Secret. Rispondere `N` a entrambe le domande su Traefik. Sametime usa così il Traefik di K3s e la classe Ingress `traefik`. Mantenere privati i valori generati, i file dei Secret e gli URL firmati.

## 5. Installare con il post-renderer SELinux

**Su Rocky come root.** Scegliere una coppia di categorie SELinux dedicata ai due pod che condividono il PVC delle policy. Usare l'esempio solo se la coppia è assegnata al laboratorio e libera per gli altri workload. Registrare il livello nella configurazione locale per gli aggiornamenti futuri.

```bash
cd /root/sametime-setup
export SAMETIME_POLICY_SELINUX_LEVEL='s0:c123,c456'
bash ./setup-sametime.sh render
```

Nel manifest generato verificare che `admin` e `community` ricevano lo stesso livello SELinux a livello di pod e che entrambi gli Ingress di Sametime usino `traefik`. Eseguire poi **nella stessa shell**:

```bash
bash ./setup-sametime.sh install
```

Il post-renderer è stato verificato durante una nuova installazione con SELinux in modalità `Enforcing`, fino al login web. Ripetere i controlli seguenti sul proprio sistema. Vedere [TN-2026-020](../../technotes/TN-2026-020-selinux-and-sametime-policy-pvc.it.md).

## 6. Verificare rollout e login web

**Su Rocky come root:**

```bash
k3s kubectl -n kube-system get deployment traefik
k3s kubectl get ingressclass traefik
k3s kubectl -n sametime get pods,pvc,ingress
```

Traefik deve risultare `1/1`. Attendere PVC in stato `Bound` e pod di Sametime pronti. Verificare poi l'accesso alle policy e la risoluzione di LDAP dal pod Community:

```bash
k3s kubectl -n sametime rollout status deploy/community --timeout=300s &&
k3s kubectl -n sametime exec deploy/community -c community -- sh -ec '
  test -r /local/notesdata/policy/policies.user.xml
  test -r /local/notesdata/policy/policies.server.xml
  getent ahostsv4 sametime-openldap
' &&
getenforce
```

**Nel browser del proprio computer:** Il FQDN del laboratorio deve risolversi nell'indirizzo dell'host Rocky e il client di prova deve poter raggiungere HTTPS. Per l'accesso diretto si può usare `/etc/hosts` e limitare TCP 443 all'origine di prova nei firewall coinvolti. In un laboratorio isolato con accesso SSH si può usare un tunnel verso Traefik. Verificare il certificato del laboratorio e accedere con un utente LDAP di prova. La prova è completata quando il login riesce con SELinux in modalità `Enforcing` senza patch manuali al deployment.
