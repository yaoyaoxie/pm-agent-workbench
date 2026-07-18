# name
pm-workbench-solution-scope

# description
Turn a validated problem into a bounded solution scope with options, tradeoffs, non-goals, v1 / v2 phasing, dependencies, and explicit scope-creep controls.

# when_to_use
Use this skill when the problem is clear enough to compare solution routes and decide what will be included in the current product iteration.

# inputs
- Problem definition brief.
- User stories, evidence pack, constraints, success signals, and existing product context.
- Candidate solution ideas, stakeholder constraints, technical dependencies, and timeline.
- Known compliance, data, permission, or operational requirements.

# outputs
- Solution scope brief.
- Option comparison and recommended scope.
- In-scope, out-of-scope, future-scope, and parking-lot list.
- v1 / v2 phasing and scope-change rule.
- Dependencies, risks, assumptions, and rollout notes.

# workflow
1. Restate the problem and success signals.
2. Generate or collect plausible solution options.
3. Compare options by user value, feasibility, risk, time, maintainability, and evidence fit.
4. Select a recommended scope and explain the tradeoffs.
5. Define v1 scope, v2 / later scope, explicit non-goals, and rejected scope.
6. Create a parking lot for valid but deferred ideas.
7. Add a scope-change rule: any new in-scope item must name the problem it serves and identify what moves out, what timeline changes, or what risk is accepted.
8. Identify dependencies, data needs, permission rules, operational impacts, and owner-tagged unresolved decisions.
9. Produce a scope brief ready for prototype or PRD work.

# human_confirmation_points
- Confirm the selected option and rejected alternatives.
- Confirm tradeoffs among speed, coverage, quality, and risk.
- Confirm scope boundaries and future-scope promises.
- Confirm the v1 / v2 split and parking-lot ownership.
- Confirm what happens if a stakeholder adds scope after PRD drafting starts.
- Confirm owners for unresolved dependencies.

# quality_bar
- Scope follows the problem definition and evidence.
- Non-goals are explicit enough to prevent scope creep.
- Tradeoffs are visible, not hidden inside the recommendation.
- v1 / v2 / parking-lot boundaries are visible.
- New scope has an explicit change rule.
- Dependencies and risks have owners or next checks.
- The output can guide prototype, PRD, and acceptance criteria work.

# failure_modes
- Choosing the first requested solution without option comparison.
- Expanding scope to satisfy every stakeholder.
- Creating a future-scope list that sounds like a commitment.
- Accepting new scope without removing scope, extending timeline, or naming risk.
- Omitting rollout, permissions, data, or operational constraints.
- Making future-scope commitments without qualification.
- Producing scope too vague to estimate or prototype.

# example_prompt
"Create a solution scope brief for this problem definition. Compare options, recommend v1 scope, separate v2 and parking-lot items, define non-goals, add scope-change rules, and list risks, owners, and dependencies."
