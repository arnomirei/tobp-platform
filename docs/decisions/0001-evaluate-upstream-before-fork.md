# ADR 0001: Evaluate upstream before maintaining a fork

- **Status:** Accepted for the evaluation phase
- **Date:** 2026-12-26

## Context

The project needs a modular business platform and is evaluating Frappe Framework and ERPNext as a possible foundation. A permanent fork would increase upgrade and maintenance costs before the project has established which upstream capabilities are unsuitable.

## Decision

Use the official Frappe/ERPNext distribution for the initial evaluation. Put experiments in separate TOBP-owned apps and configuration wherever possible. Do not modify or copy upstream application source into this repository as a substitute for a maintained upstream dependency.

## Consequences

- Upstream versions and source provenance must be recorded.
- Extension points and app lifecycle behavior must be tested.
- Any required upstream patch must be documented with rationale and an upstream contribution assessment.
- A fork may be reconsidered only after a reproducible proof of concept demonstrates that supported extension points are insufficient.
