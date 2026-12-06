# TN-2026-010 – UserInfo Resolution

Stand 2026-12-05: beide LDAP-Binds erfolgreich. Community meldet für user01 mehrfach Login mit korrektem DN; Proxy meldet isLoggedIn:true. Danach UserInfoEvent userInfoQueryFailed, ST_USERINFO_UNKNOWN_USER (80000005), ST_ERROR_VPRESOLVE_UNRESOLVABLE, HTTP 500. Auth gibt HTTP 401 an Browser zurück. Einzelne andere Versuche melden ST_CONNECT_BAD_LOGIN (80000211).

LDAP-Ziel ist der interne OpenLDAP-Service auf 1389, nicht der zuvor erwogene externe Domino-Server. Hypothesen: UserInfo-Konfiguration, LDAP-Attributzuordnung, Policies und Benutzerzuordnung. Keine dieser Ursachen ist bestätigt. Keine Konfigurationsänderung zur Behebung vorgenommen. Untersuchung bewusst vertagt (BL-001 bis BL-003). Kein vollständiger Webclient-Login oder Chat nachgewiesen.

## Nachtrag – Rocky-Lab mit 12.0.4

Im separaten Rocky-Lab mit Sametime 12.0.4 gelang die Webanmeldung mit einem LDAP-Testbenutzer. Dieser Befund klärt die frühere UserInfo-Ursache auf Ubuntu 12.0.3 nicht. Siehe [TN-2026-018](TN-2026-018-sametime-12.0.4-chat-only-installation-and-startup.md).
