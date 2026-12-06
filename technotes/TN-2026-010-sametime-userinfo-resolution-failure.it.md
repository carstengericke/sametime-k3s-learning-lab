# TN-2026-010 – Risoluzione UserInfo

Al 2026-12-05, entrambi i bind LDAP sono riusciti. Community segnala più accessi di user01 con il DN corretto e Proxy riporta isLoggedIn:true. Seguono UserInfoEvent userInfoQueryFailed, ST_USERINFO_UNKNOWN_USER (80000005), ST_ERROR_VPRESOLVE_UNRESOLVABLE e HTTP 500. Auth restituisce HTTP 401 al browser. Alcuni altri tentativi riportano ST_CONNECT_BAD_LOGIN (80000211).

La destinazione LDAP attiva è il servizio OpenLDAP interno sulla porta 1389. Il server Domino esterno era stato preso in considerazione in precedenza. Le ipotesi da verificare riguardano configurazione di UserInfo, mappatura degli attributi LDAP, policy e associazione degli utenti. La configurazione è rimasta invariata. L'indagine è stata rinviata (da BL-001 a BL-003). L'accesso completo dal client web e la chat non sono ancora stati dimostrati.

## Aggiornamento – laboratorio Rocky con 12.0.4

Nel laboratorio Rocky separato con Sametime 12.0.4, un utente LDAP di prova ha effettuato l'accesso via web. L'esito non chiarisce la causa del precedente problema UserInfo su Ubuntu con Sametime 12.0.3. Vedere [TN-2026-018](TN-2026-018-sametime-12.0.4-chat-only-installation-and-startup.it.md).
