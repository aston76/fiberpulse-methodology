# FiberPulse Methodology

Public, versioned methodology and wire contracts for FiberPulse/FiberWatch PH.
The project describes measured Internet performance; it never represents an
NDT7 result as physical line capacity or proof that an ISP caused an incident.

## Contract policy

- `schemas/` is the canonical machine-readable source.
- `openapi/` describes the public ingestion and read APIs.
- Every accepted measurement carries `schema_version`, `methodology_version`
  and `confidence_version`.
- Breaking changes require a new major schema. Existing agents remain accepted
  for the published compatibility window.
- Cloudflare Speed Test and Ookla are not providers in v1.

## Licensing

Proprietary source-available license. The methodology is visible for
transparency and review only; copying, modifying, redistributing or creating
derivative work requires a separate written agreement. See [LICENSE](LICENSE).
Third-party measurement infrastructure remains governed by its own terms.
