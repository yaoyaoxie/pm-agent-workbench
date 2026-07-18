# name
pm-workbench-prototype-output

# description
Produce a product prototype that turns the selected solution scope into inspectable user flow, screen structure, interaction behavior, and acceptance-ready output.

# when_to_use
Use this skill when a scoped solution needs a prototype for stakeholder review, user walkthrough, design alignment, or PRD validation.

# inputs
- Solution scope brief.
- User stories, workflow stages, roles, permissions, data objects, and acceptance intent.
- Existing product conventions, B2B web interface standards, navigation model, and visual constraints.
- Required screens, states, sample data, and review questions.
- Automation assumptions, manual operation boundaries, and any backend / rules / notification dependency.

# outputs
- Prototype.
- Prototype notes with automatic vs manual interaction boundaries.

# workflow
1. Absorb the target user flow from trigger to completion, including branch paths and fallback states.
2. Translate scope into screen inventory, navigation, data display, controls, and interaction states.
3. Apply B2B web product conventions: dense information hierarchy, predictable operations, clear status, permission visibility, and efficient repeated use.
4. Build an inspectable clickable HTML prototype when a browser-based artifact is needed.
5. Include realistic sample data, empty states, errors, loading states, disabled states, and success feedback where relevant.
6. Mark which interactions are automatic demonstrations, manual user actions, visual-only feedback, or dependent on backend jobs / rules engines.
7. Check that the prototype matches the scoped problem, user stories, and expected acceptance criteria.
8. Deliver only the prototype as the external output, with internal rationale kept out of the user-facing artifact unless requested.

# human_confirmation_points
- Confirm whether the prototype should optimize for concept validation, detailed interaction review, or PRD handoff.
- Confirm required user roles, permission states, and core workflow branches.
- Confirm whether visual fidelity, interaction fidelity, or speed is the priority.
- Confirm which actions are real user actions versus automatic system behavior.
- Confirm any business, compliance, or brand constraints that affect the prototype.

# quality_bar
- The prototype is usable as a first review surface, not just a static description.
- Core flow, alternate paths, and important states are represented.
- Interface choices follow the product's domain and usage frequency.
- The prototype can be checked against scope and acceptance criteria.
- Automatic vs manual boundaries are explicit enough for PRD handoff.
- External output exposes the prototype, not internal tooling names or private implementation context.

# failure_modes
- Producing a decorative mockup that does not exercise the real workflow.
- Hiding important states such as empty, error, permission-denied, or loading.
- Making a consumer-style landing page for an operational B2B workflow.
- Adding features not justified by the solution scope.
- Letting a demo button imply a manual workflow when the intended product behavior is automatic.
- Exposing internal tool names, machine-specific paths, or private build assumptions.

# example_prompt
"Create a prototype for this scoped B2B workflow. Represent the main path, branch states, permissions, sample data, review-ready interactions, and clearly mark automatic vs manual interaction boundaries."
