# FiberPulse methodology v1

## Interpretation

FiberPulse records an observed network experience. `download_bps`,
`upload_bps`, and `min_rtt_us` are measurements toward the selected M-Lab
server at a particular time. They are not guarantees, universal Internet
latency, or physical line-capacity measurements.

## Scheduling

Automatic NDT7 starts follow an exponential inter-arrival distribution. The
default rate is two starts per day. A compiled sliding-window guard allows no
more than four automatic starts and eight total starts in any 24-hour window.
Smart-triggered runs consume the same automatic quota. Failed local preflight
does not consume quota; reaching Locate does.

## Confidence v1

The score is an explainable policy score, not a probability:

| Component | Maximum |
|---|---:|
| Protocol and result integrity | 30 |
| Interface and route stability | 20 |
| Local-link suitability | 25 |
| Competing traffic and host state | 15 |
| VPN/proxy and attribution signals | 10 |

High confidence is 80-100, medium 60-79, and low below 60. Incomplete,
cancelled, impossible, or interface-changing results are never public-eligible.

## Public aggregation

1. Keep complete, high-confidence, non-metered measurements with no blocking
   VPN/proxy reason.
2. Compute one median for each installation/day/ISP/region/plan tier.
3. Weight those installation-day values equally.
4. Publish median, p10, p25, p75 and p90 with sample counts.
5. Compute bootstrap 95% intervals only with at least 30 installations.
6. Never compare raw values across incompatible advertised-plan tiers.

## Eligibility defaults

| Surface | Minimum evidence |
|---|---|
| ISP/province page | 50 measurements, 15 installations, 21 days, fresh within 72 hours |
| ISP national page | 200 measurements, 30 installations, 3 provinces |
| Comparison side | 100 measurements, 30 installations over 28 days |
| Public cell | 10 installations |
| Public incident | 10 active installations, 5 affected, 2 consecutive buckets |

These defaults must be recalibrated before public rankings are enabled.
