# Registro di installazione: Sametime 12.0.3 su K3s

Aggiornato al 2026-12-05. Registra la procedura provata nel laboratorio. Per ripetere l'installazione da zero servono ulteriori verifiche, così come per l'uso in produzione.

## Prima messa in funzione e profili di sicurezza Linux

La prima installazione mira a ottenere un laboratorio riproducibile. AppArmor su Ubuntu e SELinux su Rocky Linux aggiungono controlli di accesso. In caso di errore, esaminare separatamente il meccanismo coinvolto.

### Avvio rapido su una VM di prova isolata

Per un confronto temporaneo destinato a chi inizia, si può sospendere l'applicazione del controllo interessato. Su Ubuntu, se possibile, impostare solo il profilo AppArmor coinvolto su `Complain`. Su Rocky Linux, usare SELinux in modalità `Permissive`. I meccanismi rimangono caricati e forniscono indicazioni per la diagnosi. Usare questo percorso solo con dati di prova e senza aperture in ingresso. L'intero percorso di avvio rapido non è stato ancora convalidato separatamente.

Dopo il primo test riuscito, riattivare l'applicazione delle protezioni e modificare una sola impostazione alla volta. Ripetere le verifiche di avvio dei database, ricreazione dei pod, LDAP e login web. In caso di blocchi, confrontare gli eventi di audit con gli accessi effettivi ai file. Provare l'accesso esterno solo con le protezioni previste attive.

### Laboratorio con protezioni attive

Sul portatile Ubuntu AppArmor era attivo. Su Rocky Linux 9 il login web è stato confermato con SELinux in modalità `Enforcing`, dopo aver allineato i livelli SELinux del PVC condiviso delle policy e del pod Community.

- [AppArmor – Fondamenti e risoluzione dei problemi](../learning/03-security/apparmor-fundamentals-and-troubleshooting.it.md)
- [SELinux – Fondamenti e risoluzione dei problemi](../learning/03-security/selinux-fundamentals-and-troubleshooting.it.md)
- [TN-2026-009 – Segnale negato da AppArmor](../../technotes/TN-2026-009-apparmor-container-signal-denied.it.md)
- [TN-2026-020 – SELinux e PVC condiviso delle policy](../../technotes/TN-2026-020-selinux-and-sametime-policy-pvc.it.md)

## Passaggi di installazione

1. Installare Ubuntu sul portatile, K3s a nodo singolo con Traefik e local-path, e Helm 3. Limitare la lettura del file kubeconfig al proprio utente.
2. Estrarre localmente il pacchetto standard HCL. Selezionare Chat-only a nodo singolo senza monitoraggio. Escludere dalla pubblicazione i file originali.
3. Con `./prepareDeployment.sh custom-values.yaml`, abilitare MongoDB e OpenLDAP integrati, disabilitare ingress-nginx integrato, impostare FQDN e dominio del laboratorio e disabilitare LTPA. Tenere i Secret fuori dal controllo di versione.
4. Nella directory del pacchetto standard eseguire `sudo k3s ctr images import sametime_chatonly.tar`. Verificare l'importazione in containerd di K3s.
5. Eseguire `helm install sametime ./sametime-chat-only-single-node-12.0.3.tgz -f custom-values.yaml --namespace sametime --create-namespace`. Nella prova effettiva, l'importazione delle immagini è avvenuta dopo l'installazione.
6. Il container di inizializzazione MongoDB si è bloccato nella chiamata a kill dopo aver completato l'inizializzazione. L'arresto amministrativo tramite mongosh ha risolto il blocco. Vedere [CASE-2026-001](../../cases/hcl/CASE-2026-001-mongodb-init-shutdown/case.it.md). Lasciare intatta la directory dei dati.
7. Predisporre il PVC mancante per Files tramite `config/kubernetes/sametime-files-pvc.yaml`.
8. Importare o scaricare l'immagine OpenLDAP legacy e applicare la patch del repository. Entrambi i bind LDAP sono stati verificati.
9. Risolvere localmente il FQDN del laboratorio nell'indirizzo IP del nodo. Generare fuori dal repository un certificato autofirmato con SAN e pubblicarlo nel cluster come Secret TLS `tls-secret`.
10. Applicare a entrambe le risorse Ingress la patch per usare Traefik. Verificare HTTPS e la pagina di accesso.
11. L'accesso a Community è riuscito, mentre la risoluzione UserInfo fallisce. Il test completo della chat resta aperto.

Preparare con cura ogni aggiornamento Helm: MongoDB e LDAP usano ancora EmptyDir. Il PVC MongoDB e l'overlay Helm sono pronti, ma non sono stati attivati. La riproducibilità su un cluster appena creato deve essere ancora verificata.
