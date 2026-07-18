# name
pm-workbench-prd-writing

# description
Write a product spec / PRD that connects problem, evidence, scope, prototype decisions, user stories, prioritized requirements, open questions, success metrics, and acceptance standards.

# when_to_use
Use this skill when a scoped product change is ready to become a PRD for review, design, engineering, QA, or delivery coordination.

# inputs
- Problem definition, evidence pack, solution scope, user stories, and prototype notes.
- Stakeholder decisions, constraints, dependencies, rollout needs, and acceptance criteria.
- Existing product behavior, data model notes, permission rules, and analytics needs.
- Known risks, open questions, owners, timeline assumptions, and non-goals.
- Optional external context from issue trackers, backlog notes, customer research, meeting notes, support tickets, analytics, historical PRDs, design files, or prototypes.

# outputs
- PRD draft.
- Open issue list.
- Prioritized requirement table: P0, P1, and P2.
- Success metrics: leading indicators and lagging outcomes.
- Requirement traceability notes.
- Review checklist for stakeholders, design, engineering, and QA.

# workflow
1. Gather the minimum context needed from source artifacts, issue trackers, research notes, prior PRDs, design references, analytics, and support / sales / operations feedback.
2. State the product background, problem statement, target users, business goal, and explicit spec boundary.
3. Summarize evidence and decisions that justify the current scope.
4. Define goals, non-goals, success metrics, release phase, and timeline / dependency assumptions.
5. Prioritize requirements as P0, P1, and P2; P0 must be launch-blocking and independently testable.
6. Describe user flows, roles, permissions, functional requirements, key states, and prototype-page mapping.
7. Include data, analytics, operational, compliance, rollout, and dependency requirements where relevant.
8. Link requirements back to user stories, prototype decisions, and acceptance criteria.
9. Mark open questions with owner, decision impact, and blocking / non-blocking status.

# human_confirmation_points
- Confirm goals, non-goals, and release boundary before engineering commitment.
- Confirm P0 / P1 / P2 priority and whether P0 is truly release-blocking.
- Confirm open questions that block design or development.
- Confirm whether metrics and analytics are required for launch.
- Confirm whether legal, compliance, security, or operations review is required.

# quality_bar
- The PRD is decision-ready and implementation-oriented.
- Requirements are traceable to problem, evidence, scope, or user story.
- P0 / P1 / P2 priorities are explicit and prevent hidden scope expansion.
- Leading indicators and lagging outcomes are separated.
- Open questions have owners and blocking status.
- Non-goals and exclusions are explicit.
- Open questions are not hidden in requirement language.
- Acceptance and review needs are visible before handoff.

# failure_modes
- Writing a PRD as a feature description without problem and evidence.
- Mixing confirmed requirements with unresolved ideas.
- Omitting permissions, data states, exceptions, or analytics.
- Allowing prototype details to contradict written requirements.
- Treating every requested item as P0.
- Listing open questions without owners or decision impact.
- Creating a document too vague for engineering or QA to estimate.

# example_prompt
"Write a product spec / PRD from these artifacts. Include context, problem statement, goals, non-goals, P0/P1/P2 requirements, prototype mapping, success metrics, data and permission needs, risks, owner-tagged open questions, acceptance standards, and traceability notes."
