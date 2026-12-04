# Security Policy

## Scope and safe use

Q-SHIELD is intended for authorized cryptographic asset inventory and governance. Discovery must be explicitly scoped to systems the operator owns or is authorized to assess. The initial product operates in read-only mode.

## Reporting

Do not disclose suspected vulnerabilities in public issues. Contact the repository owner through GitHub's private vulnerability reporting feature when available.

Include affected version/commit, impact, reproduction conditions, and a mitigation proposal. Do not include customer secrets, private keys, credentials, or unnecessary personal data.

## Engineering requirements

- Never collect, transmit, log, or persist private keys.
- Protect credentials and enrollment tokens; store only appropriately hashed or encrypted forms.
- Use TLS for transport and mTLS for managed agents.
- Validate tenant authorization on every tenant-scoped operation.
- Apply bounded timeouts, concurrency, and request rates to discovery.
- Verify signatures and provenance of agent updates.
- Log security-relevant administrative actions without logging secrets.
- Keep dependencies reviewed and patched.

## Disclosure

Coordinate remediation and release timing with the reporter. Do not publish exploit details before a fix or mitigation is available.
