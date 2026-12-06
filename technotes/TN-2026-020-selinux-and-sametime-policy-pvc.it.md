# TN-2026-020 – SELinux e PVC condiviso delle policy di Sametime

Stato: nuova installazione con post-renderer Helm e login web confermati il 2026-12-06 nel laboratorio Rocky con SELinux in modalità `Enforcing`. Aggiornamento da verificare.

## Ambiente

Sametime 12.0.4 Chat-only a nodo singolo su Rocky Linux 9.8 e K3s `v1.37.2+k3s1` con integrazione SELinux. Admin e Community usano lo stesso `sametime-policy-pvc` e lo stesso sottopercorso del volume, `policy`.

## Sintomo e risultati della diagnosi

Dopo la nuova installazione, il login web falliva con HTTP 401. L'utente LDAP esisteva e il bind diretto riusciva. Nel Proxy, a `isLoggedIn:true` seguiva `policyQueryFailed` con `ST_SERVICE_NONAVAIL`. Admin riusciva a leggere i file delle policy. Community riceveva `Permission denied` sullo stesso volume, anche se entrambi i processi usavano UID 1000.

Il contesto del processo Admin e quello dei file sul volume avevano le stesse categorie SELinux. Community ne usava altre. Impostando inizialmente il livello solo sul container Community, i file delle policy sono diventati leggibili. I file `/etc/resolv.conf` e `/etc/hosts` forniti dal pod hanno però mantenuto le categorie del pod. Community non riusciva a leggerli. OpenLDAP era raggiungibile per IP su TCP 1389, mentre la risoluzione del nome del servizio falliva. Il Proxy ha quindi riportato `ST_ERROR_LDAP_NOT_REACHABLE`.

## Correzione provata nel laboratorio

Impostare il livello SELinux verificato sul volume delle policy e sul processo Admin a livello di **modello del pod del deployment Community**. Nello stesso intervento rimuovere l'impostazione temporanea del singolo container Community, così eredita il livello dal pod. Il campo pertinente è `spec.template.spec.securityContext.seLinuxOptions.level`. Le categorie osservate appartengono a questa esecuzione e non devono essere riutilizzate come valori fissi in altre installazioni.

La patch sul cluster ha riguardato solo il deployment Community. Dopo il rollout, Community riusciva a leggere entrambi i file delle policy e `/etc/resolv.conf` e `/etc/hosts`. La risoluzione DNS e la connessione TCP al servizio LDAP funzionavano e il successivo login web è riuscito. L'host è rimasto in modalità `Enforcing`.

## Installazione riproducibile e limiti

Il pacchetto del chart non espone nei Values `seLinuxOptions` per i due modelli dei pod. Il [post-renderer Helm](../scripts/installation/sametime-policy-selinux-renderer.sh) imposta il livello condiviso scelto per Admin e Community. Nel test sui manifest del chart originale i due deployment hanno mantenuto il proprio `fsGroup`. Il renderer ha lasciato invariati gli altri 70 manifest ricevuti. Con la patch applicata direttamente al deployment, un nuovo avvio di Admin può cambiare la corrispondenza se le etichette sono assegnate dinamicamente.

Nella nuova installazione secondo la [guida Rocky](../docs/installation/sametime-12.0.4-rocky9.it.md), il renderer è stato usato da `helm install`. Tutti e sei i PVC hanno raggiunto lo stato `Bound`. Nell'istantanea dopo circa quattro minuti tutti e 15 i pod erano pronti, compreso MUX dopo due riavvii iniziali. Community riusciva a leggere entrambi i file delle policy e a risolvere il servizio LDAP. Due utenti LDAP di prova hanno effettuato l'accesso. SELinux è rimasto in modalità `Enforcing` e la nuova installazione non ha richiesto una patch manuale. Aggiornamento Helm e chat tra due utenti restano da verificare.

Dopo ogni modifica, verificare prima l'accesso alle policy e il DNS da Community, poi il bind LDAP diretto e il login web. La chat tra due utenti resta una prova separata. Vedere i [fondamenti SELinux](../docs/learning/03-security/selinux-fundamentals-and-troubleshooting.it.md) e il [contesto di sicurezza Kubernetes](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/#assign-selinux-labels-to-a-container).

Le richieste al fornitore su Values, storage condiviso e diagnostica figurano nella [bozza HCL CASE-2026-004](../cases/hcl/CASE-2026-004-selinux-shared-policy-pvc/case.it.md).
