# Upstream components and provenance

This file records third-party components used for evaluation. It is not a substitute for reviewing the license files and notices shipped by each upstream project.

| Component | Official repository | Evaluation reference |
|---|---|---|
| Frappe Framework | https://github.com/frappe/frappe | Included in the ERPNext container image; exact framework commit/version to be recorded after startup |
| ERPNext | https://github.com/frappe/erpnext | Container image tag referenced by the upstream demo Compose file: `frappe/erpnext:v16.64.1` |
| Frappe Docker | https://github.com/frappe/frappe_docker | `docker/pwd.yml` copied from the upstream `main` branch on 2026-12-26 |

## Local copy

- `docker/pwd.yml` is an upstream demo/development Compose configuration, not a TOBP production deployment definition.
- It uses demo credentials and publishes the frontend on port 8080.
- The Compose file is copied into this repository so the evaluation environment is reproducible and reviewable. Compare it with upstream before refreshing it.
- Do not assume the image tag is the latest available release. It is the tag explicitly referenced by the upstream file at the time this copy was retrieved.

## License review

Before redistribution or commercial use, inspect the current license and notices for Frappe Framework, ERPNext, Frappe Docker, container images, and all transitive dependencies. Keep TOBP-owned licensing decisions separate from upstream licensing obligations.
