# name
pm-workbench-requirement-clarification

# description
Convert an incomplete requirement intake into a clarified requirement brief by asking targeted questions, resolving ambiguity, and defining decision-ready boundaries.

# when_to_use
Use this skill after intake when the request contains unclear users, vague goals, missing evidence, ambiguous priority, hidden constraints, or premature solution assumptions.

# inputs
- Requirement intake record.
- Stakeholder goals, user roles, scenarios, current process, and known constraints.
- Existing evidence, metrics, support cases, sales notes, customer interviews, or operational logs.
- Open questions and suspected risks.

# outputs
- Clarified requirement brief.
- Question list grouped by decision impact.
- Confirmed assumptions and unresolved assumptions.
- Requirement readiness status: ready for problem definition, needs evidence, needs stakeholder decision, or reject / defer.

# workflow
1. Read the intake record and mark every ambiguity that could change scope, priority, or acceptance.
2. Group clarification questions by user, problem, value, scenario, data, constraint, priority, and acceptance.
3. Ask only questions that change a product decision or verification path.
4. Record stakeholder answers as evidence with source and date when available.
5. Convert answers into confirmed facts, assumptions, constraints, and non-goals.
6. Identify remaining uncertainty and its impact on the next artifact.
7. Decide whether the requirement is ready for problem definition or needs more evidence.

# human_confirmation_points
- Confirm high-impact assumptions before they become scope.
- Confirm tradeoffs among time, quality, compliance, and user coverage.
- Confirm non-goals and explicitly excluded scenarios.
- Confirm whether unresolved ambiguity is acceptable for the next phase.

# quality_bar
- Clarification questions are few, sharp, and decision-relevant.
- Each answer is traceable to a stakeholder, source, or evidence item.
- The brief reduces ambiguity rather than expanding discussion.
- Remaining uncertainty is named with consequence and owner.
- The output does not invent metrics, user needs, or constraints.

# failure_modes
- Asking broad interview questions that do not affect decisions.
- Treating silence as confirmation.
- Burying unresolved assumptions inside confident prose.
- Clarifying only the requested feature while ignoring the underlying workflow.
- Letting one stakeholder define all user and business reality.

# example_prompt
"Use this intake record to create a clarification brief. Ask the smallest set of questions needed to decide scope, priority, users, success measures, and acceptance boundaries."
