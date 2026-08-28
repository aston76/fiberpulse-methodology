# Cloud data dictionary v1

Only fields present in the schemas are accepted. Unknown fields are rejected.

Forbidden fields include exact public/local IP addresses, gateways, DNS server
addresses, SSID, BSSID, hostname, hardware IDs, interface lists, email, phone,
street address, GPS coordinates, local logs, and traffic content.

The ingress service may transiently observe the source IP. It must resolve ASN,
derive a rotating rate-limit HMAC, and discard the exact value before logging or
database persistence.
