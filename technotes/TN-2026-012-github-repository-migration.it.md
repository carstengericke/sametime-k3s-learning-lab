# TN-2026-012 – Migrazione del repository GitHub

Stato: completata; la cronologia precedente resta privata

## Situazione iniziale

Il repository Ubuntu conteneva 13 commit, mentre il repository pubblico ne conteneva due. Le due cronologie non avevano una base comune. Un merge o un push forzato avrebbe potuto pubblicare la vecchia cronologia oppure sovrascrivere quella pubblica.

## Procedura

1. Creato il backup completo `pre-github-sync-6ad28ea.bundle` e verificato come descritto in [TN-2026-011](TN-2026-011-git-repository-backup-and-recovery.it.md).
2. Conservata localmente la cronologia precedente nel branch `archive/pre-publication`.
3. Ricreato `main` da `origin/main` al commit `db753cc`.
4. Verificato con successo un push in modalità dry run.

## Decisione

La cronologia precedente non verrà unita, sottoposta a rebase o inviata al remote pubblico. Le nuove modifiche pubblicabili partono esclusivamente dal `main` pubblico. Il branch di archivio e il bundle completo sono artefatti locali di ripristino.

## Convalida e protezioni

Prima di questo traguardo documentale, `main` locale e `origin/main` puntavano a `db753cc` e la directory di lavoro era pulita. Il dry run del push è riuscito. Prima di ogni push futuro occorre ricontrollare remote di destinazione, ref trasferiti e diff dei commit. In particolare, `archive/pre-publication`, i bundle e gli altri ref precedenti non devono comparire nei refspec del push.

## Limiti

La migrazione tecnica non equivale all'approvazione dei contenuti. I nuovi commit richiedono comunque controlli di sicurezza e dei diritti di pubblicazione. Poiché la vecchia cronologia non è stata pubblicata, non può essere recuperata dal remote pubblico.
