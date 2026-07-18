# name
pm-workbench-user-story

# description
Translate clarified product needs into user stories that connect role, scenario, motivation, behavior, and acceptance intent.

# when_to_use
Use this skill when a clarified requirement needs to become user-centered stories for prioritization, design, engineering planning, or PRD writing.

# inputs
- Clarified requirement brief or problem definition.
- Target user roles and affected workflows.
- User goals, pain points, triggers, current behavior, and expected outcome.
- Constraints, non-goals, and known acceptance standards.

# outputs
- User story set.
- Story map by workflow stage or user role.
- Edge cases and negative scenarios.
- Story readiness notes for PRD or acceptance-criteria work.

# workflow
1. Identify primary, secondary, and excluded user roles.
2. Map the current scenario from trigger to outcome.
3. Write stories in a consistent format that names role, need, and reason.
4. Add context notes for scenario, frequency, value, constraints, and dependencies.
5. Split stories that combine multiple goals or user types.
6. Add edge cases, failure paths, permissions, empty states, and fallback needs.
7. Mark stories that still require evidence, decision, or design exploration.

# human_confirmation_points
- Confirm whether each story reflects a real user role and scenario.
- Confirm story priority and release relevance.
- Confirm edge cases that are in scope for the current iteration.
- Confirm whether any story represents internal operational convenience rather than user value.

# quality_bar
- Stories are specific enough to guide design and acceptance.
- Each story has a clear user, trigger, desired behavior, and value.
- Stories do not smuggle implementation choices into user needs.
- Stories are split to a size that can be independently evaluated.
- Edge cases and exclusions are visible.

# failure_modes
- Writing generic stories that could apply to any product.
- Collapsing admin, operator, buyer, and end-user needs into one role.
- Turning feature tasks into user stories without user motivation.
- Ignoring permissions, data visibility, or error states.
- Creating stories that cannot be verified.

# example_prompt
"Turn this clarified requirement into user stories grouped by workflow stage. Include primary stories, edge cases, non-goals, and story readiness notes."
