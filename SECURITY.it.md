# Sicurezza e ambito

Questo repository descrive un progetto formativo. Usarlo esclusivamente in un ambiente di test isolato e fidato, con dati di prova. La configurazione non è approvata per la produzione. Evitare l'esposizione a Internet senza protezioni.

## Limiti noti (2026-12-05)

- MongoDB integrato usa ClusterIP e non impone l'autenticazione. Nel namespace non sono state rilevate NetworkPolicy.
- MongoDB e OpenLDAP usano attualmente EmptyDir. La ricreazione dei pod può causare la perdita dei dati.
- Sono stati osservati blocchi di segnali da parte di AppArmor. L'attribuzione precisa e la soluzione restano da stabilire. Evitare la disattivazione globale come soluzione predefinita.
- HTTPS e Ingress sono stati verificati nel laboratorio; hardening per la produzione e gestione dei certificati restano aperti.
- Dopo un riavvio forzato di K3s, la readiness del Proxy ha indicato temporaneamente Ready anche in assenza della connessione a Community.
- Le risorse scarseggiano e molti container non hanno limiti configurati.

## Pubblicazione

Escludere dalla pubblicazione Secret, token, password, chiavi private, file kubeconfig, backup, log non redatti e dati di supporto riservati. Controllare anche la cronologia Git e i metadati dei documenti. Ridistribuire archivi di installazione, immagini e chart originali HCL solo se si dispone dei diritti necessari. Prevedere la rotazione delle credenziali esposte.

Il bundle Git completo e il branch locale di archivio contenente la vecchia cronologia non sono destinati alla pubblicazione. I file bundle sono esclusi da `.gitignore`; prima di ogni push occorre comunque controllare esplicitamente ref e diff.

## Obiettivi formativi

La fase 3 tratta autenticazione, TLS, gestione di certificati e password, RBAC, NetworkPolicy, cifratura dei Secret e protezione dei backup. L'approvazione per l'uso in produzione richiede una valutazione separata.
