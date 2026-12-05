# TN-2026-009 – Segnale negato da AppArmor

<!-- apparmor-learning-detail -->
## Analisi del caso e piano di convalida

Aggiornato al 2026-12-05. Laboratorio Ubuntu/K3s, Sametime 12.0.3. Inizializzazione MongoDB: `kill -15` è stato negato e l'inizializzazione si è bloccata. L'arresto amministrativo di MongoDB ha consentito l'avvio. OpenLDAP 2.6.10: due errori di kill e codice di uscita 1. Il riavvio nello stesso pod ha riutilizzato i dati già presenti in EmptyDir. In seguito entrambi gli utenti di prova LDAP si sono autenticati direttamente.

Audit OpenLDAP alle 11:06:58 UTC: due volte DENIED, operation=signal, comm=setup.sh, signal=term, requested_mask=send, denied_mask=send, profile=cri-containerd.apparmor.d, peer=cri-containerd.apparmor.d//&unconfined. Orario e numero di eventi corrispondono ai log dei container. Per MongoDB sono stati osservati messaggi analoghi, ma la correlazione diretta tra PID resta da verificare. Le evidenze non dimostrano un difetto specifico di K3s, Ubuntu o HCL.

### Indagine aperta (BL-008)

Rilevare profili effettivi, sovrapposizione dei profili, versioni del runtime e regole per i segnali. Riprodurre il comportamento separatamente dal laboratorio in esercizio e verificare gli aggiornamenti e le combinazioni di runtime supportate. Applicare rimedi mirati dopo aver chiarito la causa. Il criterio di successo è un'inizializzazione senza rifiuti di segnale (DENIED) con le protezioni ancora attive. I database esistenti su EmptyDir restano in esecuzione durante questo test.

[Modulo formativo](../docs/learning/03-security/apparmor-fundamentals-and-troubleshooting.it.md)

## Ricognizione aggiuntiva (2026-12-05)

242 profili caricati, di cui 163 in Enforce, 3 in Complain e 76 in Unconfined. 100 processi in modalità Enforce. CoreDNS, Traefik, MongoDB, OpenLDAP e i processi Sametime riportano il profilo sovrapposto `cri-containerd.apparmor.d//&unconfined`. OpenLDAP non ha un `securityContext` esplicito a livello di container e il `securityContext` del pod è vuoto.

Altri eventi DENIED nell'audit: killall (ptrace/read), mongodump e mongorestore (signal/urg). Il backup e la simulazione di ripristino sono comunque riusciti. Il ripristino effettivo resta da provare. La preemption di Go è una spiegazione plausibile per SIGURG e rimane da confermare. Non è stato dimostrato alcun collegamento con l'errore UserInfo.
