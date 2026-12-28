# Command reconciliation — historical delivery note

> **Historical record (pre-v2.6.0).** This page originally tracked how the Aegis work moved from a feature branch into the canonical repository. Most statements below describe that earlier state and are superseded by [CHANGELOG.md](../CHANGELOG.md), [ROADMAP.md](../ROADMAP.md), the [v3.0.0 release notes](releases/v3.0.0.md) and [docs/AEGIS_CLAIMS.md](AEGIS_CLAIMS.md).

**Snapshot date:** 2026-12-27 · **Historical branch:** `feat/aegis-omega` · **PR:** #83

## What this page records

- The Aegis proof-of-effect work was developed on a feature branch and reviewed through PR #83.
- PR #83 was merged into `Yousofalali/qat` `main` at `d78ad1c`.
- The Aegis, Probe, Oracle, browser Lens and evidence-engine surfaces landed in the v2.6.0 release line. Optional hash-only authorization binding, the Windows memory ceiling and signed Claude Code hooks followed in v2.7.0.
- The canonical Pages site is <https://yousofalali.github.io/qat/>.

## Historical non-claims

These were true at the snapshot and remain useful context:

- Aegis was introduced as a research preview and has not been independently audited.
- Aegis effect transactions cover regular-file content effects on a trusted recorder. They are not crash-atomic and do not include a persistent ledger, external anchor or witness network.
- The optional authorization binding is a hash commitment only. It does not validate a token or passport signature, issuer, audience, expiry, revocation, DPoP or nonce.
- Probe, Oracle and the evidence engine were source-built research prototypes, not audited production services.
- No customer, revenue, partnership, press coverage, certification, standards adoption or external audit was claimed.

## Where current status lives

- [v3.0.0 release notes](releases/v3.0.0.md) and [CHANGELOG.md](../CHANGELOG.md) — what shipped.
- [ROADMAP.md](../ROADMAP.md) — v3.1 and v4.0 priorities, including external anchoring, hardware-rooted attestation, package distribution and external review.
- [docs/EAT_ATTESTATION.md](EAT_ATTESTATION.md) · [docs/ATTESTATION_BINDING.md](ATTESTATION_BINDING.md) · [docs/PASSPORT_ZK.md](PASSPORT_ZK.md) · [docs/LINUX_SANDBOX_EVIDENCE.md](LINUX_SANDBOX_EVIDENCE.md) — v3 evidence details and limits.
- [docs/COMPETITIVE_LANDSCAPE.md](COMPETITIVE_LANDSCAPE.md) — source-backed comparison snapshot.
