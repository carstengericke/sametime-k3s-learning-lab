# TN-2026-002 – Importazione delle immagini in containerd

Le immagini HCL non potevano essere scaricate per mancanza di accesso al registry. Il comando `sudo k3s ctr images import sametime_chatonly.tar` ha importato 16 immagini con il tag 20250602-1757. `sudo k3s crictl images` ne ha confermato la disponibilità. I deployment HCL con IfNotPresent hanno potuto usare le immagini locali. La soluzione temporanea è stata provata nel laboratorio a nodo singolo. HCL non ha confermato che si tratti della procedura standard. Le immagini devono essere disponibili anche sugli eventuali altri nodi.
