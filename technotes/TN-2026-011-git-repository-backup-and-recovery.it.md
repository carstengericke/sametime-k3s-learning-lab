# TN-2026-011 – Backup e ripristino del repository Git

Stato: convalidato per il trasferimento del bundle e il controllo del repository

## Ambiente

Migrazione del repository del laboratorio da Ubuntu al Mac di amministrazione prima della sincronizzazione pubblica. Il bundle `pre-github-sync-6ad28ea.bundle` contiene l'intera cronologia precedente e non è destinato alla pubblicazione.

## Obiettivo e procedura

Prima di modificare branch o remote è stato creato un bundle Git completo. Dopo il trasferimento da Ubuntu al Mac è stato verificato il checksum SHA256. È stato quindi eseguito con successo un clone dal bundle e, nel clone, `git fsck`.

Il bundle è un backup del repository, non dei dati applicativi di Sametime. Non deve essere aggiunto a questo repository pubblico né trasferito a un remote pubblico.

## Convalida

- Controllo SHA256 dopo il trasferimento: riuscito.
- Clone dal bundle: riuscito.
- Controllo degli oggetti Git nel clone: riuscito.
- Il test dimostra il recupero degli oggetti Git in questo caso, ma non costituisce ancora un processo periodico di backup e ripristino.

## Indicazioni per il ripristino

In caso di ripristino, creare prima una copia di lavoro dal bundle ed eseguire `git fsck`. Controllare branch e remote solo in seguito. La cronologia archiviata resta locale e non viene unita alla cronologia pubblica né pubblicata.

## Limiti

Restano da definire posizione di conservazione, protezione degli accessi, cifratura, rinnovo periodico e un secondo test indipendente di ripristino. Il bundle può contenere materiale che non deve essere reso pubblico.
