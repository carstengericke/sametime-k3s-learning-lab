# Sicurezza e ambito

Questo repository descrive un progetto formativo. Usarlo esclusivamente in un ambiente di test isolato e fidato, con dati di prova. La configurazione non è approvata per la produzione. Evitare l'esposizione a Internet senza protezioni.

## Limiti noti (2026-12-05)

- MongoDB integrato usa ClusterIP e non impone l'autenticazione. Nel namespace non sono state rilevate NetworkPolicy.
- MongoDB e OpenLDAP usano attualmente EmptyDir. La ricreazione dei pod può causare la perdita dei dati.
- Sono stati osservati blocchi di segnali da parte di AppArmor. L'attribuzione precisa e la soluzione restano da stabilire. Evitare la disattivazione globale come soluzione predefinita.
- Il funzionamento di HTTPS e Ingress non è ancora stato verificato.
- Le risorse scarseggiano e molti container non hanno limiti configurati.

## Pubblicazione

Escludere dalla pubblicazione Secret, token, password, chiavi private, file kubeconfig, backup, log non redatti e dati di supporto riservati. Controllare anche la cronologia Git e i metadati dei documenti. Ridistribuire archivi di installazione, immagini e chart originali HCL solo se si dispone dei diritti necessari. Prevedere la rotazione delle credenziali esposte.

## Obiettivi formativi

La fase 3 tratta autenticazione, TLS, gestione di certificati e password, RBAC, NetworkPolicy, cifratura dei Secret e protezione dei backup. L'approvazione per l'uso in produzione richiede una valutazione separata.
