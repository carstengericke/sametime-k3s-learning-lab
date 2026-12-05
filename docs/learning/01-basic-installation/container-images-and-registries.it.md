# Immagini dei container e registry

Un'immagine contiene l'applicazione e il suo ambiente di esecuzione. Un registry rende disponibili le immagini. Repository e tag identificano una versione. Il digest identifica un contenuto preciso.

K3s usa containerd. Il comando `sudo k3s crictl images` mostra le immagini disponibili in locale. `crictl pull` scarica un'immagine senza modificare il deployment. Con `Always` si risolve il riferimento tramite il registry a ogni avvio del container. Con `IfNotPresent` si usa l'immagine locale quando disponibile.

## Esercitazione

Confrontare l'immagine configurata nel deployment OpenLDAP con le immagini locali. Scaricare l'immagine già provata, `docker.io/bitnamilegacy/openldap:2.6.10`, e osservare che il solo download non ripara il pod esistente.

L'immagine legacy è una soluzione temporanea per il laboratorio. Manutenzione e supporto restano da confermare.
