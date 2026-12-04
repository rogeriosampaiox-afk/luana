# Initial Risk Model

## Purpose

The score prioritizes remediation work. It is not a probability of attack, a compliance certification, or proof that an asset is exploitable.

## Initial weighted dimensions

| Dimension | Weight |
|---|---:|
| External exposure | 20% |
| Data sensitivity | 25% |
| Required confidentiality lifetime | 20% |
| Cryptographic weakness/context | 20% |
| Migration readiness gap | 15% |

Each dimension is normalized to 0–100. The weighted result is also 0–100.

## Required evidence

An assessment must record:
- asset and service identity;
- observation timestamp and collector version;
- protocol and negotiated/advertised algorithms where available;
- certificate/public-key metadata (never private keys);
- exposure and data classification source;
- confidentiality lifetime assumption and its owner;
- rule-set version, score components, and human-readable rationale.

## Guardrails

- Do not label a host vulnerable solely because it uses RSA or ECC.
- Consider protocol version, actual negotiation, key size, use case, exposure, data sensitivity, and compensating controls.
- Unknown values remain unknown; do not silently treat missing evidence as safe.
- Human review is required before a migration plan is approved.
