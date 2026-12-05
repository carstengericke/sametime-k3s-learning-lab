# TN-2026-003 – OpenLDAP Image nicht verfügbar

Stand: 2026-12-05. Sametime 12.0.3 Chat-Only, K3s-Lab.

## Problem
Das Chart verwendet fest `docker.io/bitnami/openldap:latest` mit `Always`. Der Pull meldete NotFound; der Pod blieb in ImagePullBackOff.

## Workaround
`sudo k3s crictl pull docker.io/bitnamilegacy/openldap:2.6.10` war erfolgreich. Der versionierte Strategic Merge Patch setzt das alternative Image und `IfNotPresent` (Commit `5c6a8be`).

## Ergebnis
Rollout erfolgreich, OpenLDAP 2.6.10 läuft. Administrator-Bind und Suche liefern user01 und user02. Anonymer Bind wird abgelehnt. Benutzer-Bind und Sametime-Anmeldung stehen noch aus.

Beim ersten Start meldete libservice.sh Zeile 64 `kill: Permission denied`; Exit-Code 1. Nach einem Container-Neustart startete slapd mit vorhandenen EmptyDir-Daten. Zusammenhang mit AppArmor ist eine Hypothese, keine bestätigte Ursache.

## Grenzen
Keine bestätigte HCL-Supportfähigkeit oder Sicherheitswartung des Legacy-Images. EmptyDir ist nicht podübergreifend persistent. Helm kann den Live-Patch überschreiben. Nur isoliertes Lab.
