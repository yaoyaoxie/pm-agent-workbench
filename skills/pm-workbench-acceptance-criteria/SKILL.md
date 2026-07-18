# name
pm-workbench-acceptance-criteria

# description
Convert product scope and requirements into observable acceptance criteria that guide implementation, QA, review, and release decisions.

# when_to_use
Use this skill when a requirement, PRD, prototype, or user story needs testable completion standards.

# inputs
- PRD, solution scope, user stories, prototype, and known constraints.
- Target users, workflows, roles, permissions, data states, and edge cases.
- Quality expectations, analytics needs, compliance constraints, and rollout plan.
- Existing test or release standards if available.

# outputs
- Acceptance criteria set.
- Scenario checklist.
- Given / When / Then criteria for core behavior.
- Edge-case and negative-case checklist.
- Verification notes for product, design, engineering, and QA.

# workflow
1. Identify the behaviors that must be true for the requirement to be accepted.
2. Write core criteria in Given / When / Then form when scenario behavior matters.
3. Write criteria as observable outcomes, not implementation wishes.
4. Cover main path, alternate paths, permissions, data states, empty states, errors, recovery, and negative cases.
5. Include non-functional criteria such as performance, accessibility, analytics, security, audit, or operational readiness when relevant.
6. Map criteria back to user stories, PRD sections, P0 / P1 / P2 priority, or prototype states.
7. Separate launch-blocking P0 must-pass criteria from P1 / P2 recommended checks.
8. Produce a checklist suitable for review and QA planning.

# human_confirmation_points
- Confirm release-blocking criteria versus recommended checks.
- Confirm edge cases that are mandatory for the current release.
- Confirm whether Given / When / Then criteria are complete enough for QA to execute independently.
- Confirm who signs off: product, design, engineering, QA, operations, compliance, or stakeholders.
- Confirm whether any acceptance item requires production data or human QA.

# quality_bar
- Criteria are testable by inspection, execution, data check, or stakeholder validation.
- Core behavior is expressed as Given / When / Then or an equally observable format.
- Each critical workflow and state has coverage.
- Must-pass and optional checks are separated.
- Criteria avoid vague language such as "good", "simple", or "fast" unless quantified.
- Acceptance maps back to scope and PRD.

# failure_modes
- Repeating requirements as acceptance criteria without observable checks.
- Ignoring negative paths and permission boundaries.
- Creating criteria that cannot be tested in review, staging, or QA.
- Writing Given / When / Then statements that hide vague words such as "properly", "quickly", or "normally".
- Overloading the checklist with non-blocking preferences.
- Forgetting analytics, audit, or operational readiness when they are part of success.

# example_prompt
"Create acceptance criteria for this PRD and prototype. Use Given / When / Then for core flows, separate P0 must-pass from P1/P2 checks, and include edge cases, permissions, data states, error handling, analytics, and verification notes."
