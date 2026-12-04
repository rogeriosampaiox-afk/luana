# Architecture

## Goals

Q-SHIELD inventories cryptographic usage, explains risk, measures post-quantum readiness, and governs migration. It supports on-premises deployments first and a cloud multi-tenant model without requiring inbound connectivity from customer networks.

## Initial shape

Start as a modular Go application, not a fleet of microservices:

- `cmd/qshield-api`: HTTP API entry point.
- `internal/`: domain modules and application services.
- `agent/`: future outbound-only infrastructure agent.
- PostgreSQL: system of record.
- React + TypeScript: planned web console.
- Worker processes: extracted only when workload or scaling justifies them.

## Trust boundaries

1. Browser to API: TLS, authenticated sessions, MFA, CSRF protection where cookie sessions are used.
2. Agent to control plane: outbound mTLS; short-lived enrollment; per-agent identity and revocation.
3. API to database: least-privilege database role, parameterized queries, tenant context.
4. Discovery to target: explicit allowlists, bounded concurrency/timeouts, read-only protocol handshakes.

## Tenant isolation

Every tenant-owned record carries a tenant identifier. The application authorizes tenant access on every request. PostgreSQL row-level security is defense in depth, not a replacement for application authorization. Background jobs must set and clear tenant context safely.

## Discovery safety

- No internet-wide scanning or implicit subnet expansion.
- Require an approved target list and documented authorization.
- Default to TCP/TLS metadata collection only.
- Never request private keys or attempt authentication bypass.
- Rate-limit per scan and per destination; support cancellation.
- Record scan scope, operator, timestamps, collector version, and evidence provenance.

## Cryptographic data handling

Persist public certificate metadata and observed handshake properties only. Do not persist private keys, session secrets, or raw authentication material. Minimize certificate-chain retention and define retention controls before production use.

## Risk engine

A score from 0 to 100 is a prioritization aid, not a mathematical probability of compromise. Each assessment records evidence, rationale, rule version, and timestamp. Algorithm names alone do not establish exploitability.

## PQC strategy

Map cryptographic inventory to recognized standards and implementation capabilities. NIST FIPS 203 (ML-KEM), FIPS 204 (ML-DSA), and FIPS 205 (SLH-DSA) are reference standards. Distinguish algorithm standardization from FIPS 140-3 module validation. Do not claim quantum resistance for classical algorithms such as RSA, ECDSA, or Ed25519.

## Deployment

On-premises: Linux host/appliance, API, PostgreSQL, reverse proxy, optional agents. The core control plane must be operable without a cloud dependency.

Cloud: organization-scoped tenancy, strong isolation, regional data controls, and outbound agent connections. Cloud deployment is a later milestone.
