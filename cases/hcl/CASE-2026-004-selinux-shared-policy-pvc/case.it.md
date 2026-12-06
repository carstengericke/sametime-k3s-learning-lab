# Errore di accesso al PVC condiviso delle policy tra Admin e Community con SELinux attivo

ID locale: CASE-2026-004

Stato: bozza

ID caso HCL: in attesa

## Ambiente

Chart gestito HCL Sametime 12.0.4 Chat-only a nodo singolo, Rocky Linux 9.8 x86_64, K3s v1.37.2+k3s1 con integrazione SELinux di containerd e Helm 3.22.1. L'host usa SELinux in modalità `Enforcing`. Admin e Community montano lo stesso PVC `local-path`, `sametime-policy-pvc`, con sottopercorso `policy`. L'ambiente è un laboratorio formativo.

## Comportamento osservato

Dopo una nuova installazione, tutti i pod hanno raggiunto lo stato Ready. Il login web restituiva HTTP 401. L'utente di prova esisteva e il bind LDAP diretto riusciva. Nei log del Proxy, al login dell'utente seguiva `policyQueryFailed` con `ST_SERVICE_NONAVAIL`.

## Evidenze prive di dati sensibili

- Admin riusciva a leggere i file delle policy sul PVC condiviso. Community riceveva `Permission denied` sullo stesso sottopercorso, sebbene entrambi i container usassero UID 1000.
- Le categorie SELinux del volume e del processo Admin corrispondevano. Community usava una coppia diversa.
- Assegnando la coppia corrispondente al solo container Community, i file delle policy sono diventati leggibili, ma l'accesso a `/etc/resolv.conf` e `/etc/hosts` del pod è stato bloccato. LDAP era raggiungibile per IP, mentre la risoluzione del servizio falliva. Proxy riportava `ST_ERROR_LDAP_NOT_REACHABLE`.
- Impostare il livello corrispondente sul **modello del pod** Community e rimuovere l'impostazione sul singolo container ha ripristinato l'accesso alle policy, DNS, la connettività TCP verso LDAP e il login web con SELinux in modalità `Enforcing`.
- I template Admin e Community esaminati costruiscono il contesto di sicurezza del pod senza un'impostazione Values per `seLinuxOptions`.

## Soluzione temporanea

Nel laboratorio originale, Community ha ereditato dal modello del pod il livello SELinux verificato per Admin e per il volume. La patch diretta ha usato le categorie già assegnate. Una successiva installazione da zero ha usato un post-renderer Helm locale per assegnare un livello condiviso dedicato a entrambi i modelli. Tutti e 15 i pod erano pronti. Community riusciva a leggere entrambi i file delle policy e a risolvere il servizio LDAP. Due utenti di prova hanno effettuato l'accesso con SELinux in modalità `Enforcing`. La nuova installazione non ha richiesto patch manuali. Il comportamento durante un aggiornamento resta da verificare.

## Indagine richiesta

1. Confermare la configurazione SELinux e del volume condiviso supportata per Admin e Community, inclusi storage ed etichette durante installazione, ricreazione dei pod e aggiornamento del chart.
2. Esporre nei Values il contesto di sicurezza a livello di pod per entrambi i componenti, oppure fornire un'impostazione supportata per il livello SELinux condiviso. Documentare come scegliere e delimitare il livello.
3. Testare con SELinux in modalità `Enforcing` l'accesso alle policy, la risoluzione DNS di LDAP e il login web dopo un rollout. Valutare messaggi distinti per gli errori di accesso alle policy e per credenziali non valide, oltre a controlli diagnostici o di readiness ove appropriato.

## Ambito e stato

La bozza descrive una prova di laboratorio. Il supporto per K3s e Rocky Linux, il comportamento con altri driver di storage e il percorso di aggiornamento restano da verificare. Sono esclusi credenziali, manifest completi, log grezzi e identificativi dell'host.
