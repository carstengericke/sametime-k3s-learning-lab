# Sametime on K3s – Learning Lab

## Visione

Eseguire HCL Sametime in ambienti separati di sviluppo e convalida per imparare e insegnare Kubernetes e K3s con un'applicazione reale. Le osservazioni vengono documentate in modo verificabile su GitHub e possono costituire la base per proposte di miglioramento a HCL.

## Destinatari

Amministratori, consulenti tecnici e persone che vogliono imparare a usare Sametime, Linux e Kubernetes.

## Approccio

Prima si rende operativa un'installazione della chat. Poi si affrontano persistenza, sicurezza, esercizio e valutazione degli ambienti di produzione dei clienti. Errori, ipotesi, test e soluzioni temporanee fanno parte del percorso. Ogni fase si basa sulle precedenti.

Il Mac viene usato per amministrazione e manutenzione del repository. Una VM Hetzner Cloud ancora da definire è prevista come riferimento di sviluppo; il laboratorio Ubuntu esistente `devlab01` resta invariato fino alla convalida indipendente del tutorial. I dettagli e i prerequisiti aperti sono descritti in [ADR-0001](docs/architecture/decisions/ADR-0001-separate-development-and-validation-environments.it.md). Non è stata ancora creata alcuna risorsa cloud.

## Ambito

Il laboratorio non costituisce un'architettura di riferimento pronta per la produzione. Il supporto HCL e l'idoneità di K3s per i clienti verranno valutati in seguito. I rischi di sicurezza vengono documentati fin dall'inizio e gli interventi vengono prioritizzati in base al rischio e alla fase formativa. Il laboratorio rimane in un ambiente di test fidato, privo di dati di produzione.

## Criteri di successo

Nella prima fase, due utenti di prova riescono ad accedere e chattare e la procedura può essere ripetuta in un ambiente separato. Nelle fasi successive, si richiedono test riproducibili di persistenza e ripristino, misure di hardening verificabili e una valutazione documentata dell'idoneità alla produzione.
