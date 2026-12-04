# Q-SHIELD

**Quantum-Resistant Cryptographic Security Management**

Q-SHIELD is a cryptographic asset discovery, risk governance, and post-quantum migration management platform for enterprise environments. It is designed for on-premises deployments and a future multi-tenant cloud service.

> **Repository status:** public bootstrap repository. This project contains no production secrets. Change visibility to private before adding proprietary implementation details, customer data, credentials, or sensitive architecture.

## Product principles

- Use established standards and vetted cryptographic libraries; never invent cryptographic algorithms.
- Begin with authorized, read-only discovery.
- Never collect or persist private keys.
- Make findings evidence-based, explainable, timestamped, and reproducible.
- Require explicit approval for any future change-capable operation.
- Support disconnected/on-premises operation without mandatory cloud connectivity.
- Enforce tenant isolation, least privilege, and auditable administration.

## Initial scope

1. **Crypto Discovery:** inventory TLS endpoints, certificates, protocol versions, key types, and algorithm metadata.
2. **Risk Engine:** prioritize findings using exposure, data sensitivity, confidentiality lifetime, cryptographic weakness, and migration readiness.
3. **PQC Readiness:** map observed cryptography to post-quantum standards and compatibility requirements.
4. **Migration Manager:** create, review, approve, and track migration plans; no automatic production changes in the MVP.
5. **Monitoring & Audit:** retain change history and auditable records.
6. **Infrastructure Agent:** outbound mTLS communication, scoped collection, and signed update verification.

## Technology baseline

- Backend and agents: Go
- Web UI: React + TypeScript
- Database: PostgreSQL
- API: REST/JSON under `/api/v1`, documented with OpenAPI
- Deployment: Docker Compose for development and on-premises pilot
- CI: GitHub Actions

## Cryptographic standards

The roadmap includes NIST post-quantum standards:
- FIPS 203 — ML-KEM
- FIPS 204 — ML-DSA
- FIPS 205 — SLH-DSA

PQC algorithm standardization is not the same as validation of a cryptographic module under FIPS 140-3. Compatibility and implementation claims must be verified against actual product/library versions.

## Repository layout

```
cmd/                 Application entry points
internal/            Private Go application modules
pkg/                 Reusable public Go packages
web/                 React frontend (planned)
agent/               Infrastructure agent collectors and transport
migrations/          Versioned SQL migrations
deployments/         Local and on-premises deployment assets
docs/                Architecture, security, API, and operations docs
tests/               Integration, security, and end-to-end tests
.github/workflows/   CI pipelines
```

## Development status

**Version:** 0.1.0-alpha  
**Phase:** Sprint 0 — foundation

The current repository bootstrap is documentation and project scaffolding, not a production-ready security product. See [docs/ROADMAP.md](docs/ROADMAP.md) and [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## Quick start

Requirements: Go 1.23+.

```bash
go test ./...
```

## Security

Report vulnerabilities privately to the repository owner. Do not publish credentials, private keys, customer identifiers, production network inventories, or exploitable vulnerability details in public issues.

See [SECURITY.md](SECURITY.md).

## License

All rights reserved pending a formal licensing decision. No permission is granted to redistribute or use this software commercially merely by accessing this repository.
