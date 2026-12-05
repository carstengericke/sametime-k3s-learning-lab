# AppArmor – Fondamenti e risoluzione dei problemi

## Obiettivi formativi

Distinguere AppArmor da DAC, capability, Seccomp e RBAC, leggere i messaggi di audit, circoscrivere il blocco in modo riproducibile e valutare una soluzione quanto più mirata possibile.

## Fondamenti

AppArmor è un Linux Security Module per il controllo obbligatorio degli accessi (Mandatory Access Control). I profili limitano le azioni dei processi in aggiunta alle consuete autorizzazioni su utenti e file, anche per root. I container condividono il kernel dell'host. K3s usa containerd e runc. I profili effettivi dipendono da host, runtime e configurazione del pod.

- Enforce: le regole del profilo vengono applicate.
- Complain: di norma la mancanza di un'autorizzazione viene registrata senza bloccare l'azione. Le regole di diniego esplicite possono continuare ad avere effetto.
- Unconfined: il profilo AppArmor in questione non impone restrizioni. Gli altri meccanismi di sicurezza restano attivi. In presenza di profili sovrapposti, un altro profilo può continuare a limitare le azioni.

DAC disciplina i permessi di utenti e gruppi. Le capability suddividono le operazioni privilegiate, Seccomp filtra le chiamate di sistema e RBAC regola l'accesso all'API Kubernetes. Tutti questi meccanismi continuano ad avere un ruolo anche con AppArmor attivo.

## Esercitazione 1: ricognizione in sola lettura
```bash
sudo aa-status
cat /sys/module/apparmor/parameters/enabled
uname -r
sudo k3s --version
sudo k3s ctr version
kubectl get pod -n sametime -o wide
kubectl get deployment sametime-openldap -n sametime -o jsonpath='{.spec.template.spec.securityContext}{"\n"}{.spec.template.spec.containers[*].securityContext}{"\n"}'
kubectl exec -n sametime deployment/sametime-openldap -- cat /proc/1/attr/current
```
Un profilo del runtime può essere attivo anche senza impostazioni esplicite nel pod. Il PID 1 è un processo di esempio e potrebbe essere diverso dal processo che ha generato l'errore.

## Esercitazione 2: correlare gli errori nel tempo
```bash
kubectl logs -n sametime deployment/sametime-openldap --previous --timestamps
sudo journalctl -k --utc --since '2026-12-05 11:06:50 UTC' --until '2026-12-05 11:07:10 UTC' --no-pager | grep -E 'apparmor="DENIED"|operation="change_onexec"'
```
I log storici possono essere indisponibili a causa della rotazione. Il PID sull'host può differire da quello nel container. Escludere Secret e identificativi di sessione dalla pubblicazione.

Esempio del laboratorio: operation=signal, comm=setup.sh, requested_mask=send, denied_mask=send, signal=term, profile=cri-containerd.apparmor.d, peer=cri-containerd.apparmor.d//&unconfined. Il profilo del mittente nega l'invio di SIGTERM al destinatario indicato. La notazione //& indica la sovrapposizione di profili. Il destinatario può quindi essere soggetto ad altre restrizioni.

## Esercitazione 3: confronto controllato (fase 3, ancora da eseguire)

Usare esclusivamente un ambiente di test separato e privo di dati di produzione. Un piccolo programma di prova avvia un processo figlio e lo termina con SIGTERM. Provare prima con RuntimeDefault e, se necessario, confrontare con un profilo di test scelto per l'occasione. Kubernetes supporta i valori RuntimeDefault, Localhost e Unconfined per securityContext.appArmorProfile.type. Localhost richiede che il profilo sia già caricato sul nodo. Le regole di ammissione possono vietare Unconfined. Un confronto riuscito da solo non identifica la regola da correggere. Un programma semplice potrebbe non riprodurre la sovrapposizione dei profili del caso originale.

## Albero decisionale

1. Riprodurre il problema e registrare orario, processo, azione e versione del runtime.
2. Cercare una voce DENIED nel log di audit. Se manca, verificare anche DAC, capability, Seccomp, applicazione ed eventuali dati di audit mancanti.
3. Stabilire se l'operazione serve all'applicazione. In caso contrario, correggere l'applicazione.
4. Se l'operazione è necessaria, verificare le versioni supportate e gli eventuali problemi noti del runtime o della distribuzione.
5. Se serve, provare un profilo verificato e con autorizzazioni circoscritte in un ambiente separato. Evitare autorizzazioni generalizzate su segnali, file o capability. Esaminare singolarmente le proposte di aa-logprof e verificare ogni modifica prima di toccare profili dinamici del runtime.
6. Verificare che l'applicazione funzioni e che un'azione che deve restare vietata venga ancora bloccata. Documentare la modifica, la procedura di ripristino e il comportamento durante gli aggiornamenti.

## Limiti di sicurezza

Mantenere attivo AppArmor a livello globale ed evitare privileged come impostazione predefinita. Usare Complain o Unconfined solo per un confronto esplicitamente autorizzato, isolato e limitato nel tempo. L'esercitazione lascia intatto il laboratorio Sametime in esecuzione. Il rollout di un pod che usa EmptyDir può causare la perdita dei dati.

## Approfondimenti

- Ubuntu: https://documentation.ubuntu.com/server/how-to/security/apparmor/
- Kubernetes: https://kubernetes.io/docs/tutorials/security/apparmor/
- Caso pratico: [TN-2026-009](../../../technotes/TN-2026-009-apparmor-container-signal-denied.it.md)
