# TN-2026-019 – Accesso HTTPS esterno al laboratorio di formazione

Stato: accesso HTTPS diretto e login web da un IPv4 di origine autorizzato confermati il 2026-12-05.

## Situazione iniziale

La VM di formazione ha un IPv4 pubblico dinamico su una LAN IONOS dedicata. `web` e `proxy` usano il Traefik di K3s già presente. Il laboratorio usa un certificato autofirmato con il nome DNS dell'Ingress di Sametime nel SAN. Il primo accesso web è avvenuto tramite un tunnel SSH.

## Accesso diretto

1. In `/etc/hosts` sul Mac associare il FQDN del laboratorio all'IPv4 pubblico della VM. Controllare la voce se l'indirizzo DHCP cambia.
2. Rilevare l'IP pubblico di origine dal Mac che deve raggiungere il client web. La stessa verifica eseguita sulla VM restituisce invece l'indirizzo pubblico della VM.
3. Verificare l'interfaccia nel data center IONOS e sulla VM corretti usando nome, LAN e IP. Consentire TCP 443 in ingresso su tale interfaccia soltanto dall'IPv4 individuato. SSH rimane limitato separatamente all'origine amministrativa.
4. Dal Mac verificare TCP 443, quindi aprire il FQDN del laboratorio nel browser. Dopo l'apertura della regola, la connessione TCP e il login di un utente LDAP di prova sono riusciti senza tunnel.

## Limiti e smantellamento

È stato convalidato l'accesso da un solo IPv4 autorizzato con risoluzione locale. DNS pubblico, apertura di HTTPS senza limitazioni di origine, certificato con attendibilità pubblica e chat tra due utenti restano da verificare. Prima di aggiungere altre origini occorre decidere le protezioni di accesso, il certificato e la rotazione delle credenziali già esposte.

Per lo smantellamento previsto, rimuovere VM e spazio di archiviazione, LAN dedicata e voce locale nel file hosts. La regola firewall appartiene all'interfaccia di rete del laboratorio. In questa installazione non è stato riservato alcun blocco IP separato. Lo smantellamento completo resta da eseguire. Vedere la [provisioning IONOS](../docs/installation/ionos-rocky9-k3s.it.md).
