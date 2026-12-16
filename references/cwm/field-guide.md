# CWM for deployment and metadata modeling

Start at **Volume 1, §5.7 SoftwareDeployment** (PDF viewer page 171,
Figure 5-11 onward). The PDF table of contents and printed chapter pages
are separate from the viewer's page numbers. Use named sections when citing
the standard.

| Question | Where to look |
| --- | --- |
| What is a class, namespace, package, dependency or association in CWM? | Chapters 3–4, especially Core and Relationships. Read association ends, inverses and constraints before translating them into a storage model. |
| What software is deployed, where, and what does it use? | §5.7, especially §§5.7.1–5.7.3. Separate the reusable `SoftwareSystem` and `Component` from their deployed counterparts. |
| What data is available, who manages it and how is it reached? | §5.7 on `DataManager`, `DataProvider`, `ProviderConnection` and `PackageUsage`; chapter 6 for relational catalogs, schemas, tables and columns. |
| What ownership, identity and type metadata can be reused? | Chapter 5 Foundation, especially BusinessInformation, KeysIndexes and TypeMapping. |
| What transformed the data, what was scheduled, and what actually happened? | Chapter 10 for transformations, chapter 15 for process and trigger definitions, chapter 16 for executions, measurements and change requests. Keep plan and evidence separate. |

## Worked example: an inventory API and its database

1. Record the inventory product/version as a `SoftwareSystem` and its API as
   a `Component`. A production installation is a `DeployedSoftwareSystem`;
   the API placement on one actual machine is a `DeployedComponent`.
   A system's components can be deployed across machines, but each
   `DeployedComponent` identifies exactly one `Machine` and one `Component`.
   Use separate placement instances if the same component is deployed on
   two hosts.
2. Record the database as its own deployment. Use `usedComponents` to
   record a dependency from the API placement to the database deployment
   component. If modeling the access path itself, record the client as a
   `DataProvider`, the deployed DBMS as a `DataManager`, and access
   between them as a `ProviderConnection`. Relational schema metadata is
   not the deployed database server.
3. Keep service endpoints, container image digests, Kubernetes workload or
   namespace identifiers, scheduled vs. observed placement, and last-seen
   timestamps as explicit project extensions where needed. A Kubernetes
   namespace is not a CWM `Site`, and a movable workload is not a
   `Machine`. Do not invent a machine placement if it is unknown or record
   credential values in inventory metadata.

For a review, give Codex the PDF section and ask for a mapping of
**domain concept → CWM class or association → multiplicity/constraint →
project extension if needed**. Ask it to flag unsupported mappings and
to cite the PDF if a companion file differs. Model semantics first; decide
how to persist them afterward. CWM-inspired is not a conformance claim.
