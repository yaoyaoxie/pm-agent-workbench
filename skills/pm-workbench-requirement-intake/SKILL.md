# name
pm-workbench-requirement-intake

# description
Capture a raw product request into a traceable intake record that preserves original intent, source context, constraints, and unresolved questions before any solution work begins.

# when_to_use
Use this skill when a new requirement, stakeholder ask, customer complaint, internal idea, or operational pain point first enters the product manager workbench.

# inputs
- Raw request text, transcript, ticket, meeting note, or stakeholder summary.
- Request source, requester role, target users, business context, and expected timing.
- Known evidence, screenshots, data points, links, policy constraints, and dependencies.
- Any stated desired solution, urgency, or success metric.

# outputs
- Requirement intake record.
- Source trace list.
- Known data / missing data table.
- Initial classification: problem, opportunity, defect, enhancement, compliance, operational request, or unclear.
- Missing information list and first clarification queue.

# workflow
1. Preserve the original request in a clearly marked source section.
2. Identify requester, user, buyer, operator, approver, and affected system surface.
3. Separate observed facts from stakeholder interpretation and proposed solutions.
4. Extract business goal, user pain, current workaround, timing pressure, and known constraints.
5. Separate known quantitative data from missing data, including baseline, target, frequency, sample size, and owner when available.
6. Classify the request and assign an initial confidence level.
7. List missing inputs needed before scope or PRD work.
8. Produce a compact intake record that can be handed to clarification or problem-definition work.

# human_confirmation_points
- Confirm whether the recorded original intent is accurate.
- Confirm priority, deadline, and business owner.
- Confirm whether proposed solutions are mandatory constraints or only suggestions.
- Confirm whether sensitive, legal, commercial, or customer data must be redacted.
- Confirm whether missing quantitative data blocks problem definition, scope, PRD, or acceptance criteria.

# quality_bar
- The source request is preserved without rewriting it into a preferred solution.
- Facts, assumptions, and open questions are visibly separated.
- The record explains why the request matters and who is affected.
- Known data and missing data are explicit before evidence-pack work begins.
- The next step is obvious: clarify, reject, merge, research, or proceed.
- No machine-specific paths, internal-only skill names, or unverifiable claims are included.

# failure_modes
- Treating a proposed feature as the real problem without validation.
- Losing source trace or rewriting the stakeholder's intent too early.
- Omitting decision makers, affected users, constraints, or timing pressure.
- Accepting urgency without evidence.
- Deferring all quantitative evidence questions until the evidence-pack stage.
- Mixing multiple unrelated requests into one intake item.

# example_prompt
"Take this stakeholder message and turn it into a requirement intake record. Preserve the original wording, identify the likely user and business goal, separate facts from assumptions, list known data and missing data, and clarify what must be answered before PRD work."
