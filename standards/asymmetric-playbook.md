# Poison the Well — the asymmetric playbook for unverified AI

Goal: make unverified, uncontained AI the thing nobody can ship — not by
fighting it, but by making every sealed path cheaper and every unsealed path
visibly refused.

1. **Default-sealed middleware.** `createMCPProxy({ requireSeal: true })`:
   inbound calls without a verifiable `X-QAT-Sijill-Seal` get 511/401/410 and
   a QUARANTINE tag. No exceptions by default.
2. **Quarantine tags, not silence.** `unverifiedMarker()` emits
   `qat-well.quarantine/v1` records; anything downstream can filter on the
   `UNVERIFIED-AI` tag. The absence of a seal becomes the loudest signal.
3. **Contagion.** Co-Verification Certificates + revocation gossip mean a
   compromised agent's neighbors refuse it automatically. Poison spreads
   both ways: verification contaminates the network, and so does revocation.
4. **Economic gravity.** Compute marketplaces settle only on verified output
   seals; underwriters only produce packs for sealed agents (tiers A–E);
   escrow release requires delivery proof + seal. Unsealed work is
   uneconomical by construction.
5. **Regulated unlock.** The Sovereign Compute Passport is the only
   portable, offline-verifiable document carrying jurisdiction + hardware
   root + build digests + honest claim statuses. Procurement that demands a
   passport cannot buy unverifiable AI.
6. **The scoreboard.** `wellScoreboard()` publishes sealed vs quarantined
   ratios. Public naming of unsealed deployments, backed by verifiable
   receipts, is the reputational weapon.
7. **The standard.** `standards/sijill-seal-http-mcp.md` makes the seal an
   ordinary part of the web. Once seals are ordinary, their absence is
   extraordinary — that is the poisoned well.
