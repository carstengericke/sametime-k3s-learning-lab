# ADR-0001 – Separare gli ambienti di sviluppo e convalida

Stato: accettata

Data: 2026-12-05

## Contesto

Il laboratorio Ubuntu esistente contiene l'installazione originale con Sametime 12.0.3. Usare lo stesso ambiente sia per lo sviluppo sia per la verifica indipendente della guida di installazione potrebbe nascondere errori dietro lo stato preesistente o interventi manuali. Per un percorso formativo riproducibile, sviluppo e convalida devono restare distinguibili.

Il Mac di amministrazione viene usato per la manutenzione del repository e per Codex. Prima del provisioning cloud era previsto Hetzner. Per l'installazione effettiva è stato scelto IONOS con Rocky Linux 9.

## Decisione

- Il Mac viene usato per l'amministrazione e per lavorare con Codex.
- Il riferimento per sviluppo e formazione è una VM IONOS (Memory Cube M) con Rocky Linux 9.8 e Sametime 12.0.4. Usa una LAN dedicata. SSH e l'accesso HTTPS verificato sono limitati a singoli indirizzi di origine.
- Il laboratorio Ubuntu rimarrà invariato fino alla convalida indipendente del tutorial e fungerà poi da ambiente separato di convalida.
- I risultati dello sviluppo verranno trasferiti mediante documentazione e configurazioni redatte e versionate, non copiando uno stato runtime non controllato.
- Un ambiente può essere considerato di convalida soltanto quando stato iniziale e differenze sono documentati e la guida viene eseguita senza ricorrere a passaggi di sviluppo nascosti.

## Conseguenze

La separazione aumenta l'attendibilità della convalida del tutorial e riduce il rischio di ignorare riparazioni non documentate. Comporta costi infrastrutturali e manutenzione aggiuntivi. Le differenze tra gli ambienti possono introdurre nuovi errori e devono quindi essere registrate esplicitamente.

Il login web sulla VM IONOS è stato verificato. Per la convalida indipendente del tutorial è prevista una prova separata. Vedere [provisioning e K3s](../../../technotes/TN-2026-017-ionos-provisioning-and-rocky-k3s.it.md) e [installazione di Sametime](../../../technotes/TN-2026-018-sametime-12.0.4-chat-only-installation-and-startup.it.md).

## Punti aperti

- Misurare il fabbisogno di risorse per le prossime prove.
- Chiarire il supporto HCL per K3s, VM cloud e sistema operativo scelto.
- Integrare l'accesso SSH amministrativo già in uso con un modello di accesso per Codex verificato.
- Verificare in pratica sicurezza, backup e smantellamento completo.

La decisione vale per sviluppo e formazione. L'idoneità alla produzione richiede una valutazione separata.
