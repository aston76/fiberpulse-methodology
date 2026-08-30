# ADR 0001 — Country rollout wave 1 and ISP plan catalog as data

- Status: Accepted
  (phasing superseded by ADR 0002)
- Date: 2026-08-30
- Supersedes: none (first ADR)

## Context

FiberPulse launched with a Philippines-only ISP plan catalog, hardcoded in
the agent (`fiberpulse-agent/internal/plan`). The product's differentiating value is
not the speed test itself but the evidence loop: compare measured performance
with the subscribed offer, detect persistent gaps, and generate reports and
complaint drafts. That loop is only worth paying for where consumer law gives
the evidence teeth, and only maintainable where ISP offer data can be watched
without constant republishing.

The monetization model (per-country sponsor slot plus affiliate links, no
ad network inside the agent) favours countries with high broadband ARPU and
mature affiliate programmes.

## Decision

### Wave 1 target countries

In addition to the existing Philippines catalog, FiberPulse prepares catalog
data for five countries:

| Country | Legal teeth for measured-vs-advertised evidence | Monetization | Catalog feasibility |
|---|---|---|---|
| United States | FCC Broadband Labels (mandatory since April 2024) standardise advertised speeds and prices | Highest ARPU (~$64/month), highest ad CPMs, mature ISP affiliate programmes | Excellent: labels are legally structured |
| United Kingdom | Ofcom Broadband Speeds Code: contractual minimum guaranteed speed, penalty-free exit right | Strong, mature comparison-site affiliate market | Excellent: Ofcom-normalised offers |
| Germany | TKG §58: legal right to bill reduction or cancellation based on a documented measurement protocol (Bundesnetzagentur) | Strong | Good, requires German UI localization |
| France | ARCEP 60% rule and official measurement tooling | Strong | Very good: four ISPs cover nearly the whole market, no translation cost |
| Australia | ACCC enforcement (Telstra, Optus, TPG fined for speed claims); refund rights | Strong | Good, concentrated market |

The Philippines catalog stays as the volume market.

### Wave 2, deferred

Canada (CRTC Internet Code, CCTS complaints), Switzerland (high ARPU, small
volume), Spain, Brazil (Anatel minimum-speed rules, high volume, low ARPU),
India (very high volume, deferred monetization).

### Deliberately excluded

Japan, South Korea, Singapore and the Nordics have infrastructure good enough
that the advertised-vs-measured gap is small; the core pain is weak. Very low
ARPU markets carry the same entry cost for near-zero revenue. China and
Russia are out of scope.

### Catalog as data, not code

1. The contract lives here: `schemas/plan-catalog-v1.schema.json` (field-compatible
   with the agent's existing `plan.Offer` wire format).
2. Canonical data lives in `fiberpulse-platform/data/catalog/<country>.json`, one file
   per country.
3. The agent keeps shipping a bundled snapshot for local-first and offline
   use; the snapshot is refreshed from the canonical data at release time. A
   future signed catalog endpoint may refresh it between releases, using the
   same trust model as update manifests.
4. The public site reads the same canonical data. No second hand-maintained
   copy is allowed to drift.
5. Watch tooling (weekly fetch of ISP offer pages, content diff, human
   validation queue) lives in the platform. Detected price changes are never
   auto-published; a human confirms and bumps `verified_at`. The UI always shows
   "verified on ..." so stale data is never presented as current.

### Coverage strategy

Only the top ISPs per country are catalogued: in wave 1 markets the top 5-8
ISPs cover 85-95% of fixed broadband subscribers. Regional ISPs, legacy
offers and promotions are handled by the existing subscriber-entered custom
offer mechanism.

## Consequences

- Germany requires a genuine German UI localization before launch there; the
  market does not accept English-only tools.
- UK offers must be compared on the Ofcom "average speed" basis, not the
  US-style "up to" basis; `advertised_speed_basis` records this per country and the
  agent must word verdicts accordingly.
- Per-country comparison thresholds and complaint frameworks (Ofcom minimum
  guarantee, TKG §58 protocol, ARCEP 60%) are future work on the comparison
  contract; the current 70%/40% agent thresholds remain the interim default.
- Observatory publication must be reviewed per country against local privacy
  law (GDPR in EU/UK); the existing minimisation rules already exclude
  personal data, exact location and IP addresses.
- Every catalog change is reviewable in Git; no offer enters the catalog
  without an official `source_url` and a human `verified_at`.

## Alternatives considered

- Worldwide launch: rejected, the catalog and watch workload is
  unmaintainable and most countries fail the legal-teeth or monetization
  test.
- Philippines only: rejected, the monetization ceiling is too low.
- Keep the catalog hardcoded in the agent: rejected, every ISP price change
  would force an application release.
