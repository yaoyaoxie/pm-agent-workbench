# name
pm-workbench-prototype-prd-alignment

# description
Check whether the prototype and PRD describe the same product behavior, scope, states, terminology, permissions, and acceptance expectations.

# when_to_use
Use this skill when a prototype and PRD both exist and the team needs to prevent drift before review, development, or QA planning.

# inputs
- Prototype or prototype description.
- PRD draft.
- Solution scope, user stories, acceptance criteria, and known decisions.
- Product terminology, roles, permissions, and data definitions.

# outputs
- Prototype-PRD alignment report.
- Match, mismatch, and missing-item list.
- Required changes by artifact.
- Alignment status: aligned, aligned with minor fixes, needs revision, or blocked.

# workflow
1. Extract user flows, screens, states, actions, roles, permissions, and data objects from the prototype.
2. Extract the same product elements from the PRD.
3. Compare terminology, scope, required behavior, edge cases, and acceptance expectations.
4. Identify prototype-only behavior, PRD-only behavior, contradictions, and missing states.
5. Classify each mismatch by impact on engineering, QA, stakeholder expectation, or user experience.
6. Recommend which artifact should change and why.
7. Produce an alignment status with remaining risks.

# human_confirmation_points
- Confirm which artifact is source of truth when conflicts appear.
- Confirm whether prototype-only interactions are intentional scope.
- Confirm whether PRD-only requirements need prototype representation.
- Confirm whether alignment must be complete before handoff.

# quality_bar
- The report names concrete mismatches, not vague consistency concerns.
- Each mismatch has impact and recommended resolution.
- Core flows, edge states, permissions, and terminology are checked.
- Alignment status is explicit.
- The output prevents downstream interpretation disputes.

# failure_modes
- Comparing only screen names while ignoring behavior.
- Letting attractive prototype additions silently expand scope.
- Ignoring error, empty, loading, disabled, and permission states.
- Treating PRD text as complete when the prototype contradicts it.
- Producing feedback without artifact-specific change instructions.

# example_prompt
"Compare this prototype and PRD. Identify mismatches in flow, scope, terminology, states, permissions, and acceptance expectations, then say which artifact should change."
