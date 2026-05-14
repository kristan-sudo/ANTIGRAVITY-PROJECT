# Security Audit Checklist

Copy this file to `.tmp/current-audit.md` before starting.
Mark items with `[x]` as they are completed.

## Phase 1: Preparation
- [ ] Identify tech stack (language, frameworks).
- [ ] Locate dependency manifests (package.json, requirements.txt, go.mod).

## Phase 2: Automated Checks
- [ ] Run dependency audit (npm audit / pip-audit / etc).
- [ ] Log automated findings.

## Phase 3: Manual Heuristics
- [ ] Check for hardcoded secrets.
- [ ] Review authentication logic.
- [ ] Review authorization/RBAC logic.
- [ ] Check SQL/NoSQL query parameterization.
- [ ] Verify input validation and sanitization.
- [ ] Check for excessive data exposure in APIs.

## Phase 4: Reporting
- [ ] Compile findings into `.tmp/security-report.md`.
- [ ] Draft remediation steps for all High/Medium findings.
- [ ] Present summary to the user.
