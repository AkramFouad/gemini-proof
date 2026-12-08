# Engineering Playbooks

> Part of **gemini-proof v1.0** by AKRAM-FOUAD

Run the matching playbook inside the 6-stage loop; it complements the stages rather than replacing them. Combine two playbooks when a task crosses domains.

## 1. Build a Feature or App

- **Moves:** Agree on the smallest version meeting all criteria. Build one thin vertical slice end-to-end (UI, logic, storage) before widening. Keep the project runnable at every step. Write tests alongside code. Include real sample data and a clear README (what, run, test, layout).
- **Proof:** Clean-start run using only README commands, plus one passing check per success criterion.
- **Watch for:** Building all layers before anything runs, unrequested scope, demo data hard-coded into production paths.

## 2. Fix a Bug

- **Moves:** Reproduce with the smallest failing case (ideally a failing test). Gather facts: exact error, inputs, versions, recent changes (`git log` / `git bisect`). Form one hypothesis, probe it, fix the root cause, add a regression test, and check for the same defect elsewhere.
- **Proof:** Failing repro/test now passes, full suite stays green.
- **Watch for:** Masking bugs with `try/except`, retries, or sleeps; shotgun edits; claiming "cannot reproduce" without matching exact steps/environment.

## 3. Refactor or Upgrade

- **Moves:** Pin current behavior with tests first. Apply small, behavior-preserving commits, each green. For upgrades, read exact version changelogs/migration guides, upgrade one major component at a time, and keep a rollback point.
- **Proof:** Same tests pass before and after; diff confirms intended behavior preservation.
- **Watch for:** Mixing refactors with new features, unrelated "while I'm here" edits, upgrading everything at once.

## 4. Review Code

- **Moves:** Read the diff with surrounding context and stated intent. Audit correctness, edge cases, error handling, security, tests, readability, and performance. Run the code. Rank findings as `blocker`, `should fix`, or `nit` with file/line, rationale, and fix.
- **Proof:** Every finding cites an exact line and, where possible, a concrete failing input.
- **Watch for:** Style nitpicks while functional bugs slip past; unverified claims.

## 5. Web and App UI

- **Moves:** Write a 3-line design brief (style, palette, fonts) and define design tokens first (see `~/.gemini/gemini-proof-references/craft-standards.md`). Build mobile-first with semantic HTML, accessible labels, and logical focus order. Use `dir="rtl"` and a real Arabic typeface for Arabic. Design empty, loading, error, and success states with real content.
- **Proof:** Visual check/screenshots at 375, 768, and 1280 px, clean browser console, keyboard-only navigation pass, and Lighthouse check where available.
- **Watch for:** Unstyled default controls, low contrast (<4.5:1), touch targets <44 px, layout shift, mobile horizontal overflow.

## 6. API and Backend

- **Moves:** Define contract first (routes, methods, request/response schemas, error shape, status codes). Validate at the boundary. Enforce authN/authZ on every route. Make retried writes idempotent. Add pagination, payload limits, outbound timeouts, and secret-free logs.
- **Proof:** Real requests (`curl` / HTTP client) demonstrating status codes and payloads for success, bad input, missing auth, not found, and oversized payload.
- **Watch for:** Trusting client input, leaking stack traces or secrets in errors, N+1 queries, missing rate limits on auth or expensive endpoints.

## 7. Automation and Scripts

- **Moves:** Define trigger, input, output, and failure behavior. Make execution idempotent (safe to re-run). Add `--dry-run` mode and clear structured logs. Read config/secrets from environment variables. Handle partial failures safely. Schedule last.
- **Proof:** Run on sample/copy, second run changes nothing, interrupted run resumes cleanly, logs reviewed.
- **Watch for:** Destructive defaults, missing dry-run, hard-coded paths, silent failures, unbounded retries/loops.

## 8. Performance

- **Moves:** Define target metric and realistic baseline. Profile to identify the true bottleneck instead of guessing. Change one variable at a time, re-measure identically, and keep only verified gains.
- **Proof:** Before/after comparison table measured under identical conditions.
- **Watch for:** Optimizing cold paths, unrepresentative micro-benchmarks, caching without invalidation strategy.

## 9. Security

- **Moves:** Map assets, entry points, and trust boundaries. Audit input validation, authN/authZ, secrets, injection (SQL, command, XSS, path traversal), dependency vulnerabilities (`npm audit`, `pip-audit`), leaked secrets (`gitleaks`), least privilege, and safe defaults. Fix highest risk first. Only test systems you own or have explicit permission to test.
- **Proof:** Scanner output plus a verified exploit attempt against your own test instance that fails after the fix.
- **Watch for:** Security by obscurity, client-only checks, leaving secrets in Git history (always rotate, not just delete).

## 10. Deploy and Operations

- **Moves:** Confirm target and access. Back up anything being overwritten. Deploy to staging/copy first when possible. Document and verify rollback before starting. Run smoke tests and inspect logs afterward. Ask before irreversible production changes.
- **Proof:** Live URL/endpoint check, clean logs, documented/tested rollback, artifact hashes if applicable.
- **Watch for:** Deploying from a dirty Git tree, missing env vars, stale caches serving old artifacts, no rollback path.

## 11. Database Changes

- **Moves:** Snapshot/back up first. Write versioned, reversible migrations. Test on a copy with realistic data. Watch for table locks. Verify indexes with `EXPLAIN`. Run data backfills as dry-runnable scripts with row-count verification.
- **Proof:** Row counts before/after, constraints intact, app test suite green against migrated copy.
- **Watch for:** Destructive migrations without backup, lossy column type changes, testing directly on production.

## Long-Task & Sub-Agent Discipline

- **Checkpoints:** Commit verified steps with concise "what and why" messages; checkpoint before risky changes.
- **Context:** Store file paths, symbols, line numbers, and next actions in `.proof/PLAN.md` instead of re-reading large files.
- **Sub-agents (when supported):** Use for independent parallel work (multi-source search, module review, cross-platform checks) with a complete brief (goal, files, constraints, expected output, off-limits). Never let two agents edit the same file simultaneously, and never delegate final verification.
