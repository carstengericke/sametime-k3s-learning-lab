# TN-2026-006 – Ressourcenbaseline

Messung nach Start aller elf Deployments, ohne erfolgreichen Chat-Lasttest: 6,9 GiB RAM, 1,1 GiB verfügbar, 1,8 von 4 GiB Swap belegt. Container-Metriken: Scanner 984 MiB, Community 567 MiB, Proxy 347 MiB, MongoDB 116 MiB, LDAP 3 MiB; übrige Container zusammen 312 MiB. Summe 2329 MiB. Kubernetes-Metriken sind nicht gleich Host-Gesamtverbrauch. Keine Dimensionierungsempfehlung. Ressourcenoptimierung und Lasttests später.
