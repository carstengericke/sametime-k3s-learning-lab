# Tls Certificates And Secrets

TLS-Secret enthält Zertifikat und privaten Schlüssel. Base64 ist keine Verschlüsselung. SAN muss zum FQDN passen. Übung: openssl x509 -in tls.crt -noout -subject -issuer -dates -ext subjectAltName; curl --cacert tls.crt gegen den Lab-FQDN. Schlüssel niemals committen.
