# Plan catalog v1 — data dictionary

The plan catalog lists consumer ISP offers that a FiberPulse subscriber can
declare as their subscribed plan. The catalog is factual reference data: it
records what each ISP publicly advertises, with its source and verification
date. It never ranks, recommends or judges an ISP.

Canonical contract: `schemas/plan-catalog-v1.schema.json`.
Canonical data: `fiberpulse-platform/data/catalog/<country>.json`.
In-app snapshot: `fiberpulse-agent/internal/plan/` (Go), kept field-compatible.

## File level

| Field | Meaning |
|---|---|
| `schema_version` | Always `plan-catalog-v1`. Breaking changes require a new major version. |
| `country_code` / `country_name` | ISO 3166-1 alpha-2 code and display name. |
| `currency_code` | Default ISO 4217 currency for the country. |
| `advertised_speed_basis` | How the source offer states its headline speed: `up_to`, `average`, or `typical`. The agent uses this only to word comparisons; it does not create a legal threshold. |
| `offers` | Non-empty list of offers, each self-contained. |

## Offer level

Field names mirror the agent's `plan.Offer` wire format.

| Field | Meaning |
|---|---|
| `id` | Stable kebab-case identifier, unique across all countries. Never reused, even after an offer is retired; retired offers keep their ID with a `note`. |
| `isp` | Consumer-facing ISP brand name. |
| `name` | Offer name as advertised. |
| `download_mbps` / `upload_mbps` | Advertised speeds as published. `upload_mbps` is 0 when not advertised; the UI then compares download only. |
| `price_amount` / `currency_code` / `price_period` | Published recurring price. Omitted when no public price exists. Promotional conditions go in `note`, never in the price itself. |
| `category` | Short grouping label (`Fiber`, `Cable`, `Fixed wireless 5G`, `Prepaid`, ...). |
| `note` | Factual caveat shown to users: promo duration, technology, regional availability. No marketing claims. |
| `source_url` | Official ISP page used for verification. Reseller or comparison sites are not accepted as sources. |
| `verified_at` | Date of the last human check of `source_url`. Shown in the UI as "verified on ..." so a stale price is never presented as current. |
| `custom` | Always `false` in catalog files. Subscriber-entered offers exist only on the local device. |
| `day_mbps` / `night_mbps` | Optional time-of-day speeds (Philippines FiberX Time of Day). |

## Privacy

The catalog contains only public marketing data. It must never embed user
selections, account numbers, addresses or measurement results.
