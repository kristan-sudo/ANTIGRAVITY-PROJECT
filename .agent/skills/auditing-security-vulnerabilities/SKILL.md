---
name: auditing-security-vulnerabilities
description: Performs comprehensive security audits on codebases. Use when the user asks to check for vulnerabilities, review security, or validate safety before deployment.
---

# Security Vulnerability Auditor

## When to use this skill
- The user requests a security review of a specific feature or the entire codebase.
- Preparing for a production deployment and safety validation is required.
- The user mentions "security", "vulnerabilities", "OWASP", or "audit".

## Workflow

Follow this strict Plan-Validate-Execute loop:

1.  **Initialize Audit:** Copy the `audit-checklist.md` to `.tmp/current-audit.md` and use it to track state.
2.  **Static Analysis:** Run the automated SAST script (if applicable to the stack).
3.  **Manual Heuristic Review:** Evaluate the codebase against high-risk categories (auth, injection, data exposure).
4.  **Reporting:** Generate a final report in `.tmp/security-report.md` detailing findings and remediation steps.

## Instructions

### 1. Automated Validation (Low Freedom)

If the project uses Node.js or Python, attempt to run baseline automated checks first.

```bash
# Node.js environments
npm audit --json > .tmp/npm-audit-results.json

# Python environments
pip-audit --format=json > .tmp/pip-audit-results.json
```
*If a command fails, log the failure in the checklist and proceed to manual review. Do not attempt to fix the build environment unless explicitly asked.*

### 2. Manual Heuristic Review (High Freedom)

Evaluate the code for these critical vulnerabilities. Update the checklist as you progress.

*   **Injection Flaws:**
    *   Are database queries parameterized? Look for string concatenation in SQL strings.
    *   Are shell commands properly sanitized? Look for user input passed directly to `exec()` or `spawn()`.
*   **Authentication & Authorization:**
    *   Are secrets hardcoded? Check for tokens, API keys, or passwords in source files.
    *   Are session tokens securely stored (e.g., HttpOnly cookies)?
    *   Is role-based access control enforced on sensitive routes/functions?
*   **Data Exposure:**
    *   Are logs sanitizing PII (Personally Identifiable Information)?
    *   Are API responses leaking excessive database fields (e.g., returning password hashes to the frontend)?

### 3. Remediation Planning (Medium Freedom)

For every vulnerability found, provide a remediation plan in this format:

```markdown
### [Vulnerability Name] (Severity: High/Medium/Low)
**Location:** `path/to/file:lineNumber`
**Description:** Brief explanation of the flaw.
**Fix:** 
- Step 1 to resolve.
- Step 2 to test the resolution.
```

## Resources

- [Audit Checklist Template](resources/audit-checklist.md)
- [SAST Helper Script](scripts/run-sast.sh)
