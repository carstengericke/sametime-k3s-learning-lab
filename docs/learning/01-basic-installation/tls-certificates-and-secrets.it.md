# Certificati TLS e Secret

Un Secret TLS contiene il certificato e la chiave privata. Base64 è una codifica, non una cifratura. Il SAN deve corrispondere al FQDN. Per l'esercitazione, eseguire `openssl x509 -in tls.crt -noout -subject -issuer -dates -ext subjectAltName` e poi usare `curl --cacert tls.crt` con il FQDN del laboratorio. Tenere sempre le chiavi private fuori dai commit.
