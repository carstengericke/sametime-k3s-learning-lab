# 03 – Sicurezza e hardening

Prerequisiti: installazione funzionante e backup verificato.

Contenuti: Secret, differenza tra Base64 e cifratura, cifratura dei dati a riposo, rotazione delle password, autenticazione MongoDB, LDAPS, TLS, CA, cert-manager, protezione di certificati e chiavi, NetworkPolicy, RBAC, ServiceAccount, contesti di sicurezza, AppArmor, SELinux, capability, sicurezza delle immagini e protezione dei backup.

Esercitazione: introdurre una misura alla volta e verificarne l'effetto su Sametime. Convalidare con test di accesso positivi e negativi e documentare le procedure di ripristino. Vedere il [documento sulla sicurezza](../../../SECURITY.it.md).

## AppArmor

- [Fondamenti e risoluzione dei problemi](apparmor-fundamentals-and-troubleshooting.it.md)

## SELinux

- [Fondamenti e risoluzione dei problemi](selinux-fundamentals-and-troubleshooting.it.md)
- [Caso pratico: PVC condiviso delle policy di Sametime](../../../technotes/TN-2026-020-selinux-and-sametime-policy-pvc.it.md)
