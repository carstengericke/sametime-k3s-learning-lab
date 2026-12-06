# TN-2026-002 – Importazione delle immagini in containerd

Le immagini HCL non potevano essere scaricate per mancanza di accesso al registry. Il comando `sudo k3s ctr images import sametime_chatonly.tar` ha importato 16 immagini con il tag 20250602-1757. `sudo k3s crictl images` ne ha confermato la disponibilità. I deployment HCL con IfNotPresent hanno potuto usare le immagini locali. La soluzione temporanea è stata provata nel laboratorio a nodo singolo. HCL non ha confermato che si tratti della procedura standard. Le immagini devono essere disponibili anche sugli eventuali altri nodi.

## Aggiornamento – laboratorio Rocky con 12.0.4

Nel laboratorio IONOS con Sametime 12.0.4, l'importazione in containerd da `sametime_chatonly.tar` è riuscita di nuovo. Gli eventi hanno confermato la disponibilità locale dell'immagine init di Sametime. I componenti MongoDB hanno scaricato altre immagini dal proprio registry. Vedere [TN-2026-018](TN-2026-018-sametime-12.0.4-chat-only-installation-and-startup.it.md).
