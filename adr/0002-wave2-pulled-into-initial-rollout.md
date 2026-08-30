# ADR 0002 — Pull wave 2 into the initial catalog rollout

- Status: Accepted
- Date: 2026-08-30
- Supersedes: ADR 0001 (phasing only)

## Context

ADR 0001 selected five wave 1 countries (US, GB, DE, FR, AU) beyond the
Philippines and deferred Canada, Switzerland, Spain, Brazil and India to a
wave 2. While building the wave 1 catalogs, the per-country cost turned out
to be lower than estimated: the plan-catalog-v1 contract, the loader and the
dashboard country selector were already country-agnostic, so each extra
country is one data file.

## Decision

Ship all eleven countries in the initial multi-country catalog:

PH, US, GB, DE, FR, AU, CA, CH, ES, BR, IN.

The exclusion list from ADR 0001 is unchanged (Japan, South Korea,
Singapore, Nordics, very low-ARPU markets, China, Russia).

The watch cadence is monthly: once a month the official source pages are
re-checked, changes are validated by a human, and the updated catalog flows
to the agent snapshot (`make catalog`) and to the site (`npm run sync:catalog`).

## Consequences

- All other ADR 0001 decisions (catalog as data, coverage strategy, watch
  rules) remain in force.
- Germany still needs German UI localization and India/Brazil remain
  volume-first monetization markets; catalog availability does not imply a
  marketing launch in every country.
- Monthly watch replaces the weekly cadence proposed earlier; promotional
  prices rotate faster than that in some markets, which the per-offer
  `verified_at` display continues to make explicit.
