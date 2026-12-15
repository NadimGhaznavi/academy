# Unified Process field guide

This is an Academy synthesis, not a formal standard or a substitute for the 1999 book. See [source distinctions and detailed references](README.md). For repository work, follow the project's instructions; use this guide to interpret the process, not to add mandatory paperwork.

## Two dimensions, not waterfall

The four phases describe a project's evolving goals and risk, not four kinds of engineering work. An iteration picks a small objective and moves enough requirements, analysis/design, implementation and tests together to produce inspectable evidence. How much of each workflow happens varies by iteration. One release cycle can have multiple iterations in each phase.

| Phase | Question the team should be able to answer at the end | Evidence to look for |
| --- | --- | --- |
| Inception | Are the scope, intended outcomes and biggest risks understood enough to proceed? | Vision and stakeholders, representative high-value scenarios, initial risks and a plausible delivery plan. |
| Elaboration | Can the architecture handle the scenarios that carry the greatest technical risk? | Executable architecture baseline or prototypes, tested critical scenarios, revised risks and a credible construction plan. |
| Construction | Is the integrated increment sufficiently complete and tested for users to try? | Implemented scenarios, integrated build, test evidence, defects and transition readiness. |
| Transition | Does the released system work for its users in the target environment? | Deployment and acceptance results, release or rollback procedures, feedback and unresolved issues. |

Do not infer that passing a milestone means all requirements or designs are complete. Use architecture to guide decisions and iteration order; an architecture diagram is not test evidence. See the OpenUP [lifecycle description](upstream/openup/process.openup.base/deliveryprocesses/openup_lifecycle_EE511F3A.html_desc.html) and [work-product breakdown](upstream/openup/process.openup.base/deliveryprocesses/openup_lifecycle_EE511F3A.html_wpbs.html). The RUP [Best Practices paper](.downloads/rup_bestpractices.pdf) names the corresponding checkpoints Lifecycle Objectives, Lifecycle Architecture, Initial Operational Capability and Product Release; don't assume OpenUP uses all of those names.

## Trace one scenario through the models

1. **Requirements:** Identify the actor, their goal, the system boundary, trigger, normal flow and important alternate or failure flows. Record system-wide constraints separately when they apply across use cases. A use case says what outcome the system owes, not which class or database implements it.
2. **Analysis:** Identify candidate responsibilities, collaborators and domain concepts that make the behavior possible. Keep technology-independent descriptions when useful. A use-case realization shows how elements collaborate to carry out the scenario, not just a list of similarly named classes.
3. **Design:** Make the implementation commitments explicit: boundaries, interfaces, ownership of data, failure handling, and how cross-cutting quality requirements are met. Bring the architect and tester in on risks, rather than handing them a finished drawing.
4. **Implementation:** Point to the code and configuration that fulfill those commitments. Distinguish a planned component, a source artifact and a deployed/running version.
5. **Test:** Associate scenario and constraint checks with explicit inputs, observable outcomes and the version tested. Cover the normal path and meaningful alternatives separately. A linked test is not necessarily a passing test, and a passing unit test is not deployment evidence.

For an architecture-centric iteration, pick a scenario that exercises a consequential risk (such as duplicate delivery on reconnect), decide what evidence would retire that risk, and run a thin end-to-end slice rather than completing a whole model first.

## Example: a trace that can be walked in either direction

Academy illustration, not an upstream template:

| Level | Sketch |
| --- | --- |
| Use case UC-07 | An operator republishes a failed report; retrying after a timeout must not create another report. |
| Analysis AN-07 | The retry handler consults a record of the earlier request and its outcome. |
| Design DS-07 | A request key identifies the publication; persistent storage enforces key uniqueness and a replay returns the original receipt. |
| Implementation | Link DS-07 to the actual request handler, database constraint and replay path in the relevant revision. |
| Acceptance AC-07 | Submit a request, suppress its response, retry the same key, and observe one publication and the same receipt. Record what was run, against which revision, and the observed result. |

When inspecting source, walk the links backwards. If a link is missing or the code contradicts the behavior, mark the gap and separate observed behavior from intended behavior; don't invent a rationale. If the project has its own trace IDs or artifact names, keep them.

For examples of tailoring the process, see [An Enabler for Higher Process Maturity](.downloads/rup_tp178.pdf) for the development case and [Using RUP for Small Projects](.downloads/tp183.pdf) for a small-team example.
