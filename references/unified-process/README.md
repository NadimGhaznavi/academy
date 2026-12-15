# Unified Software Development Process

Start with [the field guide](field-guide.md), then open the source documents below for the tasks and work products you need. The guide and selected snapshots are available immediately after checkout, with no network access.

## Which source answers which question?

- **Original Unified Process (UP):** Ivar Jacobson, Grady Booch, and James Rumbaugh, *The Unified Software Development Process* (Addison-Wesley, 1999; original ISBN 9780201571691). [Publisher's record and sample contents](https://www.informit.com/store/unified-software-development-process-paperback-9780321822000). Use the book for the original requirements, analysis, design, implementation, and test models and how they relate. No authorized full download was verified; no copy is included.
- **Rational Unified Process (RUP):** IBM/Rational's elaboration and packaged process. The [three IBM white papers](#rup-white-papers) cover the process and show how teams tailor it.
- **Open Unified Process (OpenUP):** Eclipse's lighter variant and the practical offline specification in this directory. Its terminology is not automatically a requirement of original UP: for example, its Architecture Notebook does not imply that every UP project must use that artifact name or format.

## RUP white papers

Open the local PDFs to read offline. They are stored in the Git-ignored `.downloads/` directory. For a fresh checkout, use the IBM download links under [Rights and provenance](#rights-and-provenance).

| Local PDF | What to read it for |
| --- | --- |
| [Best Practices for Software Development Teams](.downloads/rup_bestpractices.pdf) | Iterations, phases, milestones, and disciplines. |
| [An Enabler for Higher Process Maturity](.downloads/rup_tp178.pdf) | Tailoring RUP and documenting the development case. |
| [Using RUP for Small Projects](.downloads/tp183.pdf) | A lightweight tailoring example, not the definition of UP. |

## Local OpenUP source

These HTML documents are unmodified snapshots from the Eclipse Foundation's published OpenUP **1.5.1.5 (2012-12-12)** archive. Read the HTML as text when working offline in Codex. The snapshots omit the original site's supporting assets and some cross-linked pages. The full download below preserves them.

| Question | Local reference |
| --- | --- |
| What happens across phases? | [Lifecycle description](upstream/openup/process.openup.base/deliveryprocesses/openup_lifecycle_EE511F3A.html_desc.html) and [work-product breakdown](upstream/openup/process.openup.base/deliveryprocesses/openup_lifecycle_EE511F3A.html_wpbs.html) |
| How do I plan an iteration? | [Iteration Plan](upstream/openup/practice.mgmt.iterative_dev.base/workproducts/iteration_plan_B46FED39.html) |
| What does a use case look like? | [Example specification](upstream/openup/core.tech.common.extend_supp/guidances/examples/use_case_spec_CD5DD9B1.html) |
| How does a scenario turn into design? | [Use-case realizations](upstream/openup/practice.tech.use_case_driven_dev.base/guidances/guidelines/uc_realizations_448DDA77.html) and [Design the Solution](upstream/openup/practice.tech.evolutionary_design.base/tasks/design_solution_A97CE9EA.html) |
| What records the architecture? | [Architecture Notebook](upstream/openup/practice.tech.evolutionary_arch.base/workproducts/architecture_notebook_9BB92433.html) |
| How are tests derived? | [Create Test Cases](upstream/openup/practice.tech.concurrent_testing.base/tasks/create_test_cases_D39E98A1.html) |

For the entire Eclipse reference site, from the repository root run:

```sh
bash references/unified-process/fetch-openup.sh
```

This uses curl, sha256sum and unzip to download and verify the pinned [official archive](https://archive.eclipse.org/epf/downloads/OpenUP/published/openup_published_1.5.1.5_20121212.zip), then extract it under .downloads/openup/. The archive is about 4.6 MiB. Read the files directly; there is no need to execute the legacy applet or scripts.

## Rights and provenance

IBM download links (online): [rup_bestpractices.pdf](https://public.dhe.ibm.com/software/rational/web/whitepapers/2003/rup_bestpractices.pdf), [rup_tp178.pdf](https://public.dhe.ibm.com/software/rational/web/whitepapers/2003/rup_tp178.pdf), [tp183.pdf](https://public.dhe.ibm.com/software/rational/web/whitepapers/2003/tp183.pdf). Save each file in `.downloads/` under its original filename to use the offline links above.

The snapshots under upstream/openup/ retain their upstream notices and are provided separately under [EPL-1.0](upstream/EPL-1.0.txt), not relicensed under Academy's repository license. See [About This Content](upstream/openup/about.htm), [EPF copyright](upstream/openup/core.default.release_copyright.base/guidances/supportingmaterials/epf_copyright_C3031062.html) and [IP notices](upstream/openup/core.default.release_copyright.base/guidances/supportingmaterials/intellectual_property_notices_B077124A.html). The [Eclipse release directory](https://archive.eclipse.org/justj/?file=epf/downloads/OpenUP/published) provides the complete upstream distribution.
