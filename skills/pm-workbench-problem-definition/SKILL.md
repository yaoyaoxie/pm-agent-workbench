# name
pm-workbench-problem-definition

# description
Define the real product problem behind a request, including users, current behavior, impact, root causes, constraints, and success signals.

# when_to_use
Use this skill after intake, clarification, or evidence gathering when the team needs agreement on what problem should be solved before solution design.

# inputs
- Clarified requirement brief.
- Evidence pack or available supporting material.
- User stories, workflow notes, business goals, constraints, and non-goals.
- Existing product behavior and known dependencies.

# outputs
- Problem definition brief.
- Problem statement and affected user segments.
- Impact analysis and root-cause hypotheses.
- Success signals and decision constraints.

# workflow
1. Restate the request as an observable problem, not a feature.
2. Identify affected users, scenarios, frequency, severity, and business impact.
3. Map current workflow and points of friction or failure.
4. Separate symptoms, causes, hypotheses, and evidence.
5. Define what success would look like without prescribing the exact solution.
6. Name constraints, dependencies, non-goals, and risks.
7. Decide whether the problem is worth solving now and what solution exploration should optimize for.

# human_confirmation_points
- Confirm that stakeholders agree with the problem statement.
- Confirm severity, priority, and business impact.
- Confirm non-goals and scenarios outside the current problem.
- Confirm whether evidence is strong enough to proceed to solution scope.

# quality_bar
- The problem can be understood without reading the entire source thread.
- The statement names user, context, friction, impact, and desired outcome.
- Root-cause hypotheses are labeled as hypotheses unless proven.
- Success signals are observable.
- The brief resists solution lock-in.

# failure_modes
- Defining the problem as "lack of the requested feature."
- Ignoring current workarounds and operational context.
- Treating all user segments as equally affected.
- Moving to solution scope without success signals.
- Hiding unresolved evidence gaps.

# example_prompt
"Use this clarified requirement and evidence pack to write a problem definition brief. Separate symptoms from root-cause hypotheses and define observable success signals."
