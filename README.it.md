# Sametime K3s Lab

La documentazione originale è in tedesco e i casi di supporto HCL sono in inglese. Markdown è il formato di riferimento e i file Word sono esportazioni.

- docs/: architettura, installazione, configurazione, esercizio e risoluzione dei problemi
- technotes/: singole osservazioni tecniche e soluzioni temporanee
- experiments/: rapporti di esperimento redatti con limiti delle evidenze
- cases/hcl/: casi di supporto con ID locale, stato e futuro ID HCL
- scripts/: script propri, organizzati per finalità
- config/: esclusivamente configurazioni di esempio prive di dati sensibili
- templates/: modelli
- logs/: log grezzi locali, esclusi dal controllo di versione

Non includere nei commit credenziali, JWT, chiavi private, Secret Kubernetes, log non redatti o pacchetti di installazione HCL. Il file `.gitignore` è una protezione aggiuntiva. Prima di ogni commit, controllare `git diff --cached`.

Primo caso: [CASE-2026-001](cases/hcl/CASE-2026-001-mongodb-init-shutdown/case.it.md).

## Standard della documentazione

- Markdown (.md) è il formato di riferimento.
- I file Markdown sono l'unica fonte di riferimento.
- DOCX, PDF e HTML sono formati di esportazione.
- I documenti generati sono esclusi dal controllo di versione.
- La documentazione interna e le note tecniche sono redatte in tedesco.
- I casi di supporto HCL sono redatti in inglese.

<!-- learning-lab-project -->
## Sametime on K3s – Learning Lab

Un progetto di formazione e valutazione in più fasi. Prima si avvia Sametime su un portatile, poi si esaminano persistenza, sicurezza, esercizio e possibile idoneità alla produzione. Il laboratorio non costituisce un'installazione di riferimento pronta per la produzione.

- [Visione del progetto](PROJECT.it.md)
- [Roadmap](ROADMAP.it.md)
- [Percorso formativo](docs/learning/README.it.md)
- [Installare Sametime 12.0.4 su Rocky Linux 9](docs/installation/sametime-12.0.4-rocky9.it.md)
  - [Facoltativo: predisporre una VM Rocky su IONOS](docs/installation/ionos-rocky9-k3s.it.md)
- [Ambiente di laboratorio](docs/architecture/lab-environment.it.md)
- [Decisioni architetturali](docs/architecture/decisions/ADR-0001-separate-development-and-validation-environments.it.md)
- [Stato dell'installazione](docs/installation/current-status.it.md)
- [Esperimento EXP-2026-001](experiments/EXP-2026-001-sametime-startup-and-login-readiness.it.md)
- [Sicurezza e ambito](SECURITY.it.md)
- [Standard della documentazione e contributi](CONTRIBUTING.it.md)
