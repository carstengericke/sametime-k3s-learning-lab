# TN-2026-017 – Provisioning IONOS e K3s su Rocky Linux 9

Stato: prima installazione osservata il 2026-12-05. Resta da ripetere l'intera procedura.

## Ambiente

IONOS Memory Cube M a Berlino con 4 vCPU, 16 GiB di RAM, 240 GB di spazio e Rocky Linux 9.8 (x86_64). La VM di formazione usa un'interfaccia di rete su una LAN pubblica dedicata al laboratorio. Durante il provisioning, SSH era limitato a un solo indirizzo IP amministrativo di origine.

## Prenotazione IPv4 e ripresa del provisioning

Lo script ha creato prima la LAN del laboratorio. IONOS ha poi rifiutato la prenotazione IPv4 statica con HTTP 422 per il limite personale di indirizzi riservati. In quel momento la VM non era ancora stata creata. Alla seconda esecuzione è stata riutilizzata la LAN del laboratorio, verificandone ID, nome e stato. IONOS ha assegnato alla nuova VM un IPv4 pubblico dinamico tramite DHCP.

La ripresa del provisioning è descritta nella [guida IONOS](../docs/installation/ionos-rocky9-k3s.it.md#riprendere-dopo-una-prenotazione-ipv4-rifiutata). L'indirizzo DHCP può cambiare alla deallocazione della VM o alla rimozione dell'interfaccia.

## Registrazione K3s e Helm

Sulla VM sono stati installati K3s `v1.37.2+k3s1` e il pacchetto SELinux. Subito dopo `systemctl is-active`, il controllo ha restituito `no matching resources found` perché il nodo non era ancora visibile nell'API Kubernetes. Il controllo manuale successivo ha confermato il nodo `Ready` e il funzionamento di CoreDNS, Traefik e Local Path. Non è stato necessario riavviare.

Lo script aggiornato attende la registrazione del nodo e la creazione del deployment CoreDNS prima di verificarne la disponibilità. Helm 3.22.1 è stato installato manualmente sulla VM con verifica SHA256. `helm list -A` ha confermato l'accesso al cluster. Il passaggio Helm è ora incluso nello script.

## Limiti

DHCP, SSH, K3s e Helm sono stati verificati sulla VM. L'intero flusso con l'automazione aggiunta in seguito non è ancora stato ripetuto a partire da una nuova VM. Restano aperti il supporto HCL e lo smantellamento completo.
