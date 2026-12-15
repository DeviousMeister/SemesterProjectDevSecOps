# Security Requirements

1. **No unpinned dependencies in CI.** Every GitHub Action must be pinned to a full 40-character commit SHA, not a mutable tag, to prevent a supply-chain compromise via a repointed tag.

2. **All container images must be signed and carry a verifiable provenance attestation before deployment.** No image will be deployed without passing both `cosign verify` and `gh attestation verify`, scoped to the specific workflow file that built it. 

3. **No hardcoded secrets or credentials in source code or git history.** All commits and pull requests must pass a gitleaks scan before merge.

4. **No endpoint may return data belonging to a different user without verifying ownership server-side.** Authorization checks must confirm the authenticated user owns the requested resource.

5. **All SQL queries must use parameterized statements.** String concatenation or formatting into a SQL query is prohibited and enforced by a custom static analysis rule.

6. **The application must not bind to all network interfaces by default.** The Flask app binds to `127.0.0.1` unless explicitly overridden via environment variable for containerized deployment.

7. **All container images must run as a non-root user.** The production image is built on a distroless base with no shell, limiting what an attacker can do if the app is compromised.

8. **Infrastructure changes must pass automated policy checks before merge.** Terraform changes are scanned with Checkov and evaluated against OPA policy before being applied.

9. **Any anomalous process execution inside a running container will create a runtime alert.** Enforced via Falco custom rules.

## Known gaps

- Image signature verification is not yet enforced as a hard gate at the deployment target itself.
- The EC2 instance used for deployment was created manually rather than through the Terraform/Checkov-gated IaC pipeline.
