# ADR-0001 – Separare gli ambienti di sviluppo e convalida

Stato: accettata

Data: 2026-12-05

## Contesto

Il laboratorio Ubuntu esistente `devlab01` contiene lo stato di Sametime e K3s attualmente oggetto di studio. Usare lo stesso ambiente sia per lo sviluppo sia per la verifica indipendente della guida di installazione potrebbe nascondere errori dietro lo stato preesistente o interventi manuali. Per un percorso formativo riproducibile, sviluppo e convalida devono restare distinguibili.

Il Mac di amministrazione viene usato per la manutenzione del repository e per Codex. Come prossimo riferimento di sviluppo è prevista una VM Hetzner Cloud. Non è stata ancora creata alcuna risorsa cloud. Restano da verificare tipo di VM, versione del sistema operativo, supporto HCL e accesso sicuro di Codex tramite SSH.

## Decisione

- Il Mac è l'ambiente di amministrazione e Codex, non un host di convalida Sametime.
- Una VM Hetzner Cloud ancora da definire diventerà il nuovo riferimento di sviluppo per la procedura documentata.
- `devlab01` rimarrà invariato fino alla convalida indipendente del tutorial e fungerà poi da ambiente di convalida separato.
- I risultati dello sviluppo verranno trasferiti mediante documentazione e configurazioni redatte e versionate, non copiando uno stato runtime non controllato.
- Un ambiente può essere considerato di convalida soltanto quando stato iniziale e differenze sono documentati e la guida viene eseguita senza ricorrere a passaggi di sviluppo nascosti.

## Conseguenze

La separazione aumenta l'attendibilità della convalida del tutorial e riduce il rischio di ignorare riparazioni non documentate. Comporta costi infrastrutturali e manutenzione aggiuntivi. Le differenze tra gli ambienti possono introdurre nuovi errori e devono quindi essere registrate esplicitamente.

## Decisioni aperte prima del provisioning cloud

- Definire tipo di VM e risorse necessarie.
- Scegliere la versione del sistema operativo e verificarne la compatibilità.
- Chiarire il supporto HCL per K3s, VM cloud e sistema operativo scelto.
- Verificare il modello SSH per amministrazione e Codex, compresi separazione delle chiavi e privilegi minimi.
- Definire sicurezza, costi, backup e procedura di eliminazione.

Questa ADR non autorizza il provisioning cloud e non dichiara l'architettura pianificata idonea alla produzione.
