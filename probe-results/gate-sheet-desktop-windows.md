# CNSA 2.0 gate sheet: windows-26h2-26300.10251/schannel

- Timestamp (UTC): 2026-12-31T19:13:23Z
- Platform: windows-schannel
- Verdict: **FAIL**
- UNVERIFIED lines present: 1, 4, 7, 9

| Line | Requirement | Status | Source | Evidence / Method | Notes |
|---|---|---|---|---|---|
| 1 | ML-KEM-1024 key establishment | UNVERIFIED | probe | Get-TlsEccCurve (fixture schannel-ecc-curve.txt); curl.exe schannel live (fixture schannel-live.txt) | groups not evidenced: schannel-ecc-curve.txt empty or absent and no live group line |
| 2 | ML-DSA-87 signatures | FAIL | probe | Get-TlsCipherSuite name list (fixture schannel-ciphers.txt) -- excerpt: TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384 \| TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256 | cipher list evidences only ECDHE/RSA certificate authentication; no ML-DSA |
| 3 | LMS/XMSS signing | NA | probe | not applicable: static classification (no command run); operator attestation key line3 | TLS stack has no firmware/software signing function; line applies to signing tooling, not this stack |
| 4 | SLH-DSA exclusion | UNVERIFIED | probe | scan of parsed algorithm list fixtures for SLH-DSA | absence in lists is not an attested exclusion |
| 5 | AES-256, SHA-384/512 | FAIL | probe | TLS 1.3 subset of Get-TlsCipherSuite output (fixture schannel-ciphers.txt) -- excerpt: TLS_AES_256_GCM_SHA384:TLS_AES_128_GCM_SHA256 | AES-128 TLS 1.3 suite enabled (TLS_AES_128_GCM_SHA256) |
| 6 | Pure ML-DSA-87 (no HashML-DSA reliance) | FAIL | probe | Get-TlsCipherSuite name list (fixture schannel-ciphers.txt); follows line 2 evidence -- excerpt: TLS_AES_256_GCM_SHA384 \| TLS_AES_128_GCM_SHA256 | no ML-DSA evidenced in cipher list |
| 7 | TLS profile (draft-becker-cnsa2-tls-profile-07) | UNVERIFIED | probe | schannel live TLS handshake record (fixture schannel-live.txt) | no handshake record; profile not scored; suite-list violations already measured: AES-128 TLS 1.3 suite enabled (TLS_AES_128_GCM_SHA256) (line 5 evidence) |
| 8 | Exception route | ABSENT | probe | attestation file key line8 | no valid exception-route attestation |
| 9 | Validation path | UNVERIFIED | probe | attestation file key line9 | no validation route named for the exact build |

This sheet scores a stack against the CNSA 2.0 gate (Chokmah LLC 9-line gate). It is not a certification, validation, or authorization.

Scope: CNSA 2.0 binds for National Security Systems; outside NSS it is a reference profile.
