# TN-2026-013 – Flusso di lavoro Git con più workstation

Stato: modalità operativa definita

## Ambiente

Il repository viene gestito da Ubuntu e dal Mac di amministrazione. Il Mac è l'ambiente principale per amministrazione e Codex. L'host Ubuntu `devlab01` rimane invariato fino alla convalida indipendente del tutorial.

## Modello di branch e sincronizzazione

- Il `main` pubblico è la base condivisa.
- Prima di iniziare, recuperare lo stato del remote, controllare eventuali divergenze e consentire soltanto integrazioni fast-forward.
- Creare commit piccoli e verificabili e controllare l'intero diff da pubblicare prima del push.
- Evitare modifiche simultanee e non coordinate agli stessi file sulle due workstation.
- La vecchia cronologia in `archive/pre-publication` resta locale e non deve essere inviata al remote.

Nel registro della migrazione sono stati definiti `pull.ff=only`, `push.default=simple` e `fetch.prune=true` per un uso prudente di Git. La configurazione effettiva deve essere controllata su ogni workstation, poiché non viene versionata nel repository. Chiavi SSH separate distinguono le workstation. Le chiavi private e le configurazioni SSH locali non vengono archiviate nel repository.

## Passaggio tra workstation

Prima del passaggio, completare le modifiche previste oppure documentare esplicitamente lo stato incompleto. Sulla workstation di destinazione controllare innanzitutto stato, branch, remote e differenza rispetto a `origin/main`. In caso di divergenza inattesa, non eseguire merge o operazioni forzate: identificare prima la causa e mettere al sicuro i ref.

## Convalida e limiti

Il dry run di un push dopo la migrazione è riuscito. Durante l'inventario di questa copia di lavoro, i tre valori Git non sono stati mostrati come configurazione effettiva; devono quindi essere verificati sul Mac prima del primo pull o push. Non è ancora stato documentato come test autonomo un ciclo completo di lavoro, andata e ritorno, con nuovi commit pubblici da entrambe le workstation. Le impostazioni non impediscono ogni errore: occorre comunque controllare manualmente selezione dei ref e diff.
