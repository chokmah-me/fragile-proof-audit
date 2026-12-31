# CNSA 2.0 gate sheet: ubuntu-24.04.5/openssl-3.0.13

- Timestamp (UTC): 2026-12-31T18:23:26Z
- Platform: linux-openssl
- Verdict: **FAIL**
- UNVERIFIED lines present: 4, 9

| Line | Requirement | Status | Source | Evidence / Method | Notes |
|---|---|---|---|---|---|
| 1 | ML-KEM-1024 key establishment | FAIL | probe | openssl list -kem-algorithms (fixture openssl-kem-algorithms.txt); live handshake (fixture curl-live.txt) -- excerpt: * SSL connection using TLSv1.3 / TLS_AES_256_GCM_SHA384 / X25519 / id-ecPublicKey | live handshake selected group X25519, not pure MLKEM1024 |
| 2 | ML-DSA-87 signatures | FAIL | probe | openssl list -signature-algorithms (fixture openssl-signature-algorithms.txt) -- excerpt: { 1.2.840.113549.1.1.1, 2.5.8.1.1, RSA, rsaEncryption } @ default \| { 1.2.840.10040.4.1, 1.2.840.10040.4.3, 1.3.14.3.2.12, 1.3.14.3.2.13, 1.3.14.3.2.27, DSA, DSA-old, DSA-SHA, DSA-SHA1, DSA-SHA1-ol... | signature list present without ML-DSA-87 |
| 3 | LMS/XMSS signing | NA | probe | not applicable: static classification (no command run); operator attestation key line3 | TLS stack has no firmware/software signing function; line applies to signing tooling, not this stack |
| 4 | SLH-DSA exclusion | UNVERIFIED | probe | scan of parsed algorithm list fixtures for SLH-DSA | absence in lists is not an attested exclusion |
| 5 | AES-256, SHA-384/512 | FAIL | probe | TLS 1.3 suite list from OpenSSL (fixture openssl-ciphers-tls13.txt) -- excerpt: TLS_AES_256_GCM_SHA384:TLS_CHACHA20_POLY1305_SHA256:TLS_AES_128_GCM_SHA256 | AES-128 TLS 1.3 suite enabled (TLS_AES_128_GCM_SHA256); CHACHA20_POLY1305 TLS 1.3 suite enabled (profile violation for line 7) |
| 6 | Pure ML-DSA-87 (no HashML-DSA reliance) | FAIL | probe | openssl list -signature-algorithms (fixture openssl-signature-algorithms.txt) -- excerpt: { 1.2.840.113549.1.1.1, 2.5.8.1.1, RSA, rsaEncryption } @ default \| { 1.2.840.10040.4.1, 1.2.840.10040.4.3, 1.3.14.3.2.12, 1.3.14.3.2.13, 1.3.14.3.2.27, DSA, DSA-old, DSA-SHA, DSA-SHA1, DSA-SHA1-ol... | no ML-DSA-87 evidenced |
| 7 | TLS profile (draft-becker-cnsa2-tls-profile-07) | FAIL | probe | live TLS handshake record (fixture curl-live.txt) -- excerpt: * SSL connection using TLSv1.3 / TLS_AES_256_GCM_SHA384 / X25519 / id-ecPublicKey | group X25519 is not MLKEM1024; certificate signature type id-ecPublicKey is not ML-DSA (violation); early data not evidenced |
| 8 | Exception route | ABSENT | probe | attestation file key line8 | no valid exception-route attestation |
| 9 | Validation path | UNVERIFIED | probe | attestation file key line9 | no validation route named for the exact build |

This sheet scores a stack against the CNSA 2.0 gate (Chokmah LLC 9-line gate). It is not a certification, validation, or authorization.

Scope: CNSA 2.0 binds for National Security Systems; outside NSS it is a reference profile.
