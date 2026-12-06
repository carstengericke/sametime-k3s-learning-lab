# SELinux – Fondamenti e risoluzione dei problemi

## A cosa serve SELinux?

SELinux significa Security-Enhanced Linux. È un controllo degli accessi aggiuntivo nel kernel Linux che può limitare i danni in caso di compromissione di un processo. I permessi ordinari dei file verificano utente, gruppo e modalità. SELinux applica anche una policy centrale che stabilisce se il contesto di sicurezza di un processo può accedere al contesto di un file o di un altro oggetto.

Il contesto SELinux comprende, tra l'altro, un tipo e un livello. Nei container, categorie come `c100,c200` nel livello possono separare due container. Un processo può quindi ricevere `Permission denied` anche quando il suo UID e i permessi visibili dei file gli consentirebbero l'accesso. Questo diventa rilevante quando più pod usano lo stesso volume.

## Modalità operative

- **Enforcing:** SELinux applica le regole e registra i dinieghi pertinenti.
- **Permissive:** SELinux resta attivo e registra gli accessi che altrimenti negherebbe. In questa modalità non li blocca.
- **Disabled:** La policy è disabilitata e i nuovi file non ricevono etichette SELinux. Per un breve confronto è adatta la modalità `Permissive`.

La modalità dell'host e l'integrazione dei container in K3s sono impostazioni distinte. Nel laboratorio Rocky l'host era in modalità `Enforcing` e K3s era installato con `--selinux`. [SELinux in RHEL 9](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/9/html/using_selinux/changing-selinux-states-and-modes_using-selinux) · [Supporto SELinux in K3s](https://docs.k3s.io/advanced#selinux-support)

## Diagnosi in sola lettura nel laboratorio Sametime

```bash
getenforce
k3s kubectl -n sametime exec deploy/community -c community -- sh -c '
  cat /proc/self/attr/current
  ls -Zd /local/notesdata/policy /etc/resolv.conf
  test -r /local/notesdata/policy/policies.user.xml && printf "%s\n" "Policy leggibile"
  test -r /etc/resolv.conf && printf "%s\n" "Configurazione DNS leggibile"
'
```

Per un volume condiviso, confrontare il contesto di processo di entrambi i pod con quello dei file. Verificare poi i file dell'applicazione, il DNS e il login web effettivo. Se sono disponibili dati di audit, cercare dinieghi AVC nella finestra temporale pertinente. L'assenza di un evento di audit non esclude un blocco di accesso. Il caso convalidato è descritto in [TN-2026-020](../../../technotes/TN-2026-020-selinux-and-sametime-policy-pvc.it.md).

## Confronto controllato per chi inizia

Usare esclusivamente una VM di prova dedicata, isolata dalla rete e con dati di test. Registrare la modalità iniziale. Se SELinux è già attivo, `sudo setenforce 0` sospende temporaneamente l'applicazione della policy. Eseguire un test definito, controllare gli eventi di audit e poi tornare alla modalità iniziale `Enforcing` con `sudo setenforce 1`. Confermare con `getenforce` e ripetere il test.

Cambiare una sola impostazione alla volta. Per AppArmor su Ubuntu, portare il profilo interessato in modalità `Complain` e poi riportarlo in `Enforce`. Dopo ogni modifica verificare avvio, LDAP, login web e uso dei volumi condivisi. Ripristinare l'applicazione delle protezioni previste prima di rendere nuovamente raggiungibile la VM. [Fondamenti di AppArmor](apparmor-fundamentals-and-troubleshooting.it.md)
