# name
pm-workbench-evidence-pack

# description
Build a concise evidence pack that supports product judgment with traceable observations, data, examples, and known gaps.

# when_to_use
Use this skill when a requirement, problem definition, scope decision, PRD, or review needs evidence instead of assertion.

# inputs
- Requirement intake, clarification brief, user stories, or draft PRD.
- Available data, logs, customer feedback, interviews, tickets, screenshots, analytics, market notes, or policy references.
- Claims that need support.
- Known constraints on privacy, confidentiality, or data access.

# outputs
- Evidence pack with source trace.
- Claim-to-evidence map.
- Evidence strength rating.
- Evidence gaps, risks, and recommended next observations.

# workflow
1. List the claims that need evidence.
2. Collect only evidence relevant to those claims and record the source.
3. Separate direct observation, quantitative data, stakeholder testimony, and inference.
4. Rate evidence strength by freshness, proximity to the user, sample size, and bias risk.
5. Identify contradictions, missing segments, and unverified assumptions.
6. Summarize what the evidence supports, does not support, and cannot decide.
7. Produce a compact pack suitable for problem definition, PRD review, or stakeholder alignment.

# human_confirmation_points
- Confirm whether sensitive evidence needs anonymization or exclusion.
- Confirm whether the evidence threshold is sufficient for the decision.
- Confirm how to handle conflicting sources.
- Confirm whether low-confidence assumptions can proceed with explicit risk.

# quality_bar
- Every major claim has a source, confidence level, or explicit gap.
- Evidence is not padded with irrelevant material.
- The pack makes uncertainty easier to see.
- Quantitative and qualitative evidence are not conflated.
- The output avoids invented citations, private paths, and unsupported market claims.

# failure_modes
- Cherry-picking evidence to justify a preferred solution.
- Treating stakeholder opinion as user evidence without labeling it.
- Omitting evidence gaps because they are inconvenient.
- Overweighting old, anecdotal, or indirect data.
- Creating a long archive instead of a decision-ready pack.

# example_prompt
"Create an evidence pack for this requirement. Map each product claim to supporting evidence, rate confidence, and list gaps that could change the decision."
