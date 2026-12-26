# TOBP Platform

**TarfandTech Open Business Platform** — working name; the product name is not final.

This repository is the project coordination and development entry point. The first milestone is a reproducible evaluation environment for the official Frappe Framework and ERPNext stack. No product-specific accounting behavior is implemented yet.

## Current status

- [x] Repository initialized.
- [x] Official Frappe Docker demo Compose file copied to `docker/pwd.yml`.
- [x] Codespaces development-container configuration added.
- [ ] Start the demo stack in GitHub Codespaces and verify all services. (Helper: `bash scripts/start-demo.sh`.)
- [ ] Verify the ERPNext site can be opened and authenticated.
- [ ] Record a baseline of the installed Frappe and ERPNext versions.
- [ ] Evaluate extension development with a small independent Frappe app.

## Run the evaluation stack in GitHub Codespaces

Open this repository in a Codespace. In its terminal run:

```bash
docker --version
docker compose version
docker compose -f docker/pwd.yml up -d
```

The first startup downloads several container images and creates the demo site; it can take a while. Check progress with:

```bash
docker compose -f docker/pwd.yml ps
docker compose -f docker/pwd.yml logs --tail=100
```

When the `frontend` service is running, open forwarded port **8080** from the Codespaces **Ports** tab.

Demo login (only for this disposable evaluation environment):

- Site: `frontend`
- Username: `Administrator`
- Password: `admin`

**Security:** these are upstream demo credentials. Never expose this stack to the public internet as a production service, never reuse these credentials, and do not store real customer or financial data in this environment.

Stop the stack:

```bash
docker compose -f docker/pwd.yml down
```

To remove the demo database and all persisted demo data as well:

```bash
docker compose -f docker/pwd.yml down -v
```

The second command is destructive.

## Project principles

1. Keep upstream Frappe and ERPNext code separate from TOBP-owned apps.
2. Pin and record upstream versions; do not track moving branches for reproducible evaluations.
3. Prefer independent Frappe apps over a long-lived fork unless a demonstrated technical requirement says otherwise.
4. Treat accounting correctness, auditability, authorization, tenant isolation, and offline synchronization as explicit design and test requirements.
5. Do not claim SQLite, standalone offline mode, or multi-branch synchronization support until a working proof of concept demonstrates them.
6. Keep jurisdiction-specific behavior (initially Iran) outside the generic accounting core where practical.
7. Review upstream and dependency licenses before redistribution or commercial packaging.

## Repository map

- `docker/` — upstream-based evaluation Compose configuration.
- `.devcontainer/` — GitHub Codespaces configuration.
- `docs/architecture/` — architecture notes.
- `docs/decisions/` — recorded technical decisions.
- `scripts/` — repeatable helper scripts.
- `UPSTREAMS.md` — source and version provenance.

## License

No license has been selected for TOBP-owned code yet. This repository's public visibility does not itself grant permission to reuse its contents. Upstream components retain their own licenses; see `UPSTREAMS.md`.
