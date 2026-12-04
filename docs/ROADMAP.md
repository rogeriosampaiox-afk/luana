# Product Roadmap

## 0.1.0-alpha — foundation

- [x] Repository bootstrap and project principles
- [x] Go module and baseline developer commands
- [ ] CI checks and test harness
- [ ] API health endpoint
- [ ] PostgreSQL schema and migration workflow
- [ ] Authentication, MFA, and RBAC design

## MVP milestones

### Platform
- Tenant and membership model
- Authentication, MFA, role-based authorization
- Asset inventory and audit events
- Dashboard and API pagination/filtering

### Discovery
- Authorized TLS endpoint collection
- Certificate metadata and chain observations
- TLS protocol/cipher and public-key algorithm inventory
- SSH inventory in a later iteration
- Scan history, cancellation, and evidence provenance

### Risk and PQC readiness
- Explainable risk assessments with versioned rules
- FIPS 203/204/205 standards catalog
- Compatibility/readiness mapping based on observed evidence
- Migration plans with review and approval workflow

### Agent and deployment
- Linux agent with outbound mTLS
- Secure enrollment, revocation, signed updates
- On-premises installer and backup/restore
- Windows agent and cloud service in later phases

## Release gates

A release is not production-ready until tenant isolation, authorization, auditability, secure defaults, dependency review, backup/restore, and security tests have been validated. Discovery must remain read-only until a separate change-management design and explicit approval workflow exist.
