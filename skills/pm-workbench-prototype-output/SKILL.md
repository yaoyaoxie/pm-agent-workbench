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

# outputs
- Prototype.

# workflow
1. Absorb the target user flow from trigger to completion, including branch paths and fallback states.
2. Translate scope into screen inventory, navigation, data display, controls, and interaction states.
3. Apply B2B web product conventions: dense information hierarchy, predictable operations, clear status, permission visibility, and efficient repeated use.
4. Build an inspectable clickable HTML prototype when a browser-based artifact is needed.
5. Include realistic sample data, empty states, errors, loading states, disabled states, and success feedback where relevant.
6. Check that the prototype matches the scoped problem, user stories, and expected acceptance criteria.
7. Deliver only the prototype as the external output, with internal rationale kept out of the user-facing artifact unless requested.

# human_confirmation_points
- Confirm whether the prototype should optimize for concept validation, detailed interaction review, or PRD handoff.
- Confirm required user roles, permission states, and core workflow branches.
- Confirm whether visual fidelity, interaction fidelity, or speed is the priority.
- Confirm any business, compliance, or brand constraints that affect the prototype.

# quality_bar
- The prototype is usable as a first review surface, not just a static description.
- Core flow, alternate paths, and important states are represented.
- Interface choices follow the product's domain and usage frequency.
- The prototype can be checked against scope and acceptance criteria.
- External output exposes the prototype, not internal tooling names or private implementation context.

# failure_modes
- Producing a decorative mockup that does not exercise the real workflow.
- Hiding important states such as empty, error, permission-denied, or loading.
- Making a consumer-style landing page for an operational B2B workflow.
- Adding features not justified by the solution scope.
- Exposing internal tool names, machine-specific paths, or private build assumptions.

# example_prompt
"Create a prototype for this scoped B2B workflow. Represent the main path, branch states, permissions, sample data, and review-ready interactions."
