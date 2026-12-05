# Registro di installazione: Sametime 12.0.3 su K3s

Aggiornato al 2026-12-05. Registra la procedura provata nel laboratorio. Per ripetere l'installazione da zero servono ulteriori verifiche, così come per l'uso in produzione.

## AppArmor e prima messa in funzione

Il Sametime on K3s Learning Lab adotta un approccio formativo graduale:

**Fallo funzionare. Capisci come funziona. Rendilo sicuro.
Rendilo affidabile.**

La prima fase si concentra sull'installazione e sulla messa in funzione di Sametime.

I meccanismi di sicurezza di Linux, come AppArmor, possono rendere più difficile la diagnosi dei problemi, soprattutto per chi si avvicina a Kubernetes.

### Laboratorio di avvio rapido

In un ambiente formativo isolato e non produttivo, è possibile disattivare temporaneamente AppArmor per ottenere un'installazione di riferimento funzionante.

Si consiglia una macchina virtuale Ubuntu separata, poiché la disattivazione globale riguarda anche le applicazioni al di fuori di Kubernetes.

Questo percorso di installazione è sperimentale e deve essere ancora convalidato completamente.

### Laboratorio con protezioni attive

AppArmor rimane attivo durante l'installazione. Eventuali blocchi di sicurezza vengono studiati e documentati sistematicamente.

Questo percorso corrisponde all'installazione eseguita finora sul portatile Ubuntu.

### Formazione successiva sulla sicurezza

Nella fase 3, AppArmor viene riattivato se necessario e l'installazione viene verificata nuovamente.

Si esaminano in particolare i seguenti scenari:

- Prima inizializzazione di MongoDB e OpenLDAP
- Riavvio dei container
- Ricreazione dei pod
- Backup e ripristino
- Aggiornamenti Helm
- Arresto controllato

La disattivazione temporanea di AppArmor è limitata a questa fase di laboratorio. Per la produzione occorrono altre misure.

### Approfondimenti

- [AppArmor – Fondamenti e risoluzione dei problemi](../learning/03-security/apparmor-fundamentals-and-troubleshooting.it.md)
- [TN-2026-009 – Segnale negato da AppArmor](../../technotes/TN-2026-009-apparmor-container-signal-denied.it.md)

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
