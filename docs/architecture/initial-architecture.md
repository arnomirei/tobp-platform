# Initial architecture notes

**Status:** working hypotheses; subject to proof-of-concept results.

## Product scope

The intended platform is a modular business application platform with:

- online/SaaS and customer-managed deployment options;
- accounting as the first business domain;
- later sales, purchasing, inventory, CRM, HR, and ERP capabilities;
- an extension model for independently developed apps;
- an eventual offline-capable deployment model, including local and multi-branch scenarios.

## Initial technical hypothesis

Evaluate Frappe Framework and ERPNext before committing to a fork or a replacement core.

- Frappe Framework provides the application framework and DocType model.
- ERPNext provides an existing ERP/accounting implementation to evaluate and potentially extend.
- TOBP-specific capabilities should initially live in separately maintained Frappe apps.
- Upstream source should be pinned to explicit tags or commits and upgraded through a documented process.

## Required proof-of-concept questions

1. Can a separate app add a DocType, workspace, permissions, hooks, and tests cleanly?
2. Can that app be installed, upgraded, and removed without modifying upstream files?
3. Which accounting flows are supported, and what are the posting, cancellation, and audit invariants?
4. How are company, branch, user, role, and tenant boundaries enforced?
5. What is required for Persian RTL, Jalali dates, IRR/IRT, Iranian tax rules, checks, and banking?
6. Can the framework support a reliable local-first/offline workflow? Do not assume it can.
7. What changes would be required for SaaS isolation and customer-managed deployments?
8. What license obligations apply to the framework, ERPNext, each app, and bundled dependencies?

## Financial integrity requirements

Any eventual accounting implementation must be tested for:

- balanced journal entries and atomic posting;
- immutable submitted/posted records with correction through cancellation/reversal workflows;
- period locks and permission checks;
- idempotent posting and retry behavior;
- audit history with actor, timestamp, company/branch, and source document;
- consistent general-ledger and financial-statement results;
- concurrency and duplicate-submission safety.

## Offline and synchronization requirements

Offline support is a separate engineering milestone, not an assumed framework feature. A viable design must address:

- durable local outbox and retry;
- globally unique operation/document identifiers;
- idempotent server processing;
- conflict detection and explicit resolution;
- device identity, authorization, and revocation;
- auditability and sync monitoring;
- separation of local temporary numbering from legally assigned numbering.

Last-write-wins must not silently overwrite financial transactions.

## Decisions intentionally deferred

- final product name and branding;
- repository-wide open-source license;
- database choice for standalone/offline operation;
- whether any upstream fork is necessary;
- final plugin marketplace and compatibility contract;
- production hosting and tenant topology.

These decisions require evidence from the evaluation and, for licensing, appropriate legal review.
