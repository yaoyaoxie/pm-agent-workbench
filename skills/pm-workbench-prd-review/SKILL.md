# name
pm-workbench-prd-review

# description
Review a PRD / product spec for product logic, evidence fit, scope clarity, P0 / P1 / P2 priority, implementation readiness, risk visibility, and acceptance completeness.

# when_to_use
Use this skill before PRD approval, design handoff, engineering planning, QA planning, or stakeholder review.

# inputs
- PRD draft.
- Related intake, clarification, evidence, problem, scope, prototype, and acceptance artifacts when available.
- Prototype-PRD alignment checklist.
- Product constraints, project timeline, stakeholder expectations, and review criteria.
- Known risks or areas of disagreement.

# outputs
- PRD review report.
- Blocking issues, non-blocking issues, and suggested improvements.
- Traceability and consistency check.
- Scope-creep and open-question audit.
- Approval recommendation: approve, approve with changes, revise, or block.

# workflow
1. Check whether the PRD states context, problem, users, goals, non-goals, release boundary, and success measures.
2. Confirm prototype-PRD alignment has been completed before review; if not, mark it as a blocking pre-review gap.
3. Verify that requirements trace back to evidence, scope, stories, or prototype decisions.
4. Inspect P0 / P1 / P2 priority for launch-blocking accuracy and hidden scope.
5. Inspect functional requirements for ambiguity, missing states, contradictions, and prototype drift.
6. Review dependencies, permissions, data, analytics, rollout, operational impacts, and owner-tagged open questions.
7. Check acceptance criteria, Given / When / Then coverage, and QA readiness.
8. Separate blocking issues from quality improvements and parking-lot items.
9. Produce a review report with clear owner-ready actions.

# human_confirmation_points
- Confirm whether the review is for approval, critique, or pre-handoff cleanup.
- Confirm risk tolerance for unresolved questions.
- Confirm whether any P1 / P2 item is being treated as an unstated P0.
- Confirm prototype-PRD alignment findings are resolved or explicitly accepted.
- Confirm which stakeholders must resolve blocking issues.
- Confirm whether review findings should change scope or only improve wording.

# quality_bar
- Findings are specific, evidence-based, and tied to PRD sections.
- Blocking issues are separated from suggestions.
- The review checks consistency across artifacts, not just prose quality.
- Prototype-PRD alignment is treated as a delivery gate, not a cosmetic check.
- P0 / P1 / P2, open questions, and acceptance criteria are reviewed as delivery controls.
- Scope creep is surfaced with recommended move: keep, defer, remove, or decide.
- Recommendations are actionable and owned.
- Approval status is explicit.

# failure_modes
- Polishing language while missing product logic gaps.
- Treating all feedback as equally important.
- Approving vague requirements because the intent seems obvious.
- Ignoring prototype, evidence, or acceptance mismatches.
- Running PRD review before the prototype-PRD alignment check is complete.
- Missing hidden P0 requirements, ownerless open questions, or scope creep.
- Raising broad critique without concrete fixes.

# example_prompt
"Review this PRD against the intake, problem definition, scope, prototype, and acceptance criteria. Check P0/P1/P2, open-question owners, Given/When/Then acceptance, prototype alignment, and scope creep; list blocking issues first, then improvements, and give an approval recommendation."
