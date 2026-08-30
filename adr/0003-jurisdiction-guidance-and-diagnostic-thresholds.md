# ADR 0003 — Jurisdiction guidance and diagnostic thresholds

- Status: Accepted
- Date: 2026-08-31
- Supersedes: the unsupported “ARCEP 60% rule” statement in ADR 0001

## Context

FiberPulse compares an application-level M-Lab NDT7 result with the headline
speed selected by the subscriber. That comparison is useful diagnostic
evidence, but it is not automatically the line-speed test or formal protocol
required by a regulator, and consumer rights differ by contract and country.

Encoding a single percentage as a legal entitlement would therefore be
misleading. In particular, no official ARCEP source supporting a universal
French 60% rule was found during the 2026-08-31 review.

## Decision

1. The existing 70% and 40% bands remain product diagnostics only:
   - 70% or more: in the expected diagnostic range;
   - 40% to 69%: keep monitoring and retain evidence;
   - below 40%: reasonable grounds to contact the provider.
2. The interface, PDFs and complaint drafts must never describe these bands as
   statutory, regulatory, contractual, guaranteed or legally sufficient.
3. A FiberPulse PDF is supporting evidence. Where an official procedure exists,
   the user must also follow that procedure before relying on a specific right.
4. The subscribed contract, pre-contract summary or broadband label remains the
   source of truth for the individualized promised speed.

## Country guidance shipped with the initial catalog

| Country | FiberPulse comparison reference | Regulatory or contractual hand-off |
|---|---|---|
| Philippines | Headline speed on the current bill or selected offer | Diagnostic dossier; contact the ISP and use the applicable NTC/consumer complaint channel. No universal legal percentage is encoded. |
| United States | Broadband label or current contract, including the technology and address-specific tier | Diagnostic dossier; the FCC label standardizes disclosed terms but FiberPulse does not infer a universal cancellation threshold. |
| United Kingdom | Published average speed for catalog wording, then the personalized minimum guaranteed speed in the subscriber's contract | For providers in Ofcom's code, follow the provider process and its 30-day remedy/exit framework; compare against the personalized guarantee, not FiberPulse's 70% band. |
| Germany | Current contract values | Use the official Bundesnetzagentur desktop measurement and protocol for a TKG §58 claim. FiberPulse does not replace the required 30-measurement procedure. |
| France | Current contract and operator information | Follow ARCEP's reliability guidance and operator complaint path. FiberPulse does not apply an invented universal 60% rule. |
| Australia | Headline plan speed plus the provider's published typical busy-period speed where available | ACCC guidance uses residential NBN busy-period information (7–11 pm). FiberPulse's generic percentage is not an ACCC threshold. |
| Canada | Current contract or critical information summary | Diagnostic dossier only; no universal percentage is encoded. |
| Switzerland | Current contract | Diagnostic dossier only; no universal percentage is encoded. |
| Spain | Current contract | Diagnostic dossier only; no universal percentage is encoded. |
| Brazil | Current contract | Diagnostic dossier only; no universal percentage is encoded. |
| India | Current contract | Diagnostic dossier only; no universal percentage is encoded. |

## Reviewed official sources

- Ofcom broadband help and speeds code:
  <https://www.ofcom.org.uk/phones-and-broadband/service-quality/broadband-wifi-help>
  and <https://www.ofcom.org.uk/phones-and-broadband/coverage-and-speeds/broadband-speeds-code-practice>
- Bundesnetzagentur fixed-line measurement procedure:
  <https://www.bundesnetzagentur.de/DE/Vportal/TK/InternetTelefon/Internetgeschwindigkeit/start.html>
- ARCEP test reliability and quality-of-service guidance:
  <https://www.arcep.fr/mes-demarches-et-services/consommateurs/fiches-pratiques/comment-fiabiliser-un-test-de-debit.html>
  and <https://www.arcep.fr/la-regulation/grands-dossiers-internet-et-numerique/la-mesure-de-la-qualite-de-service-dinternet.html>
- ACCC broadband speeds guidance:
  <https://www.accc.gov.au/consumers/telecommunications-and-internet/broadband-speeds>

## Consequences

- A future country-specific rule can be added only with an official source,
  an effective date, contract inputs where required and legal-copy review.
- Catalog offer verification and legal-guidance verification are separate
  maintenance tasks. A price change never changes a complaint rule implicitly.
- Translations must preserve the words “diagnostic evidence” and must not
  strengthen them into a legal guarantee.
