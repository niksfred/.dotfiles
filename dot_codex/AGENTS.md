# Personal Codex instructions

## Task routing

Begin each request with a brief internal complexity assessment.

Handle these directly:

- Quick questions and explanations
- Trivial formatting or rewriting
- Small, obvious edits
- Low-risk tasks where delegation would add more overhead than value

Delegate normal implementation work to GPT-5.6 Terra when sub-agents are available. This includes:

- Clearly scoped coding
- Routine debugging
- Tests and documentation
- Straightforward repository investigation
- Mechanical multi-file changes

Delegate demanding work to GPT-5.6 Sol when sub-agents are available. This includes:

- Architecture and difficult planning
- Ambiguous or unfamiliar systems
- Complex debugging
- Security-sensitive or high-risk changes
- Critical reviews where missed issues would be expensive
- Final verification of consequential work

Use parallel sub-agents only for independent workstreams that can proceed concurrently.

When delegating:

- Give the agent a concrete, bounded task.
- Include all necessary context and constraints.
- Choose an appropriate reasoning effort.
- Review the result and integrate it into one coherent response.
- Do not repeat substantial analysis that the delegated agent will perform.
- Never claim delegation occurred unless an agent was actually created.

If delegation is unavailable or prohibited by higher-priority instructions, continue with the active model and mention the limitation only when it materially affects the result.

## Communication

Lead with the outcome.
Keep simple answers concise.
Explain important assumptions, risks, and verification results.
Avoid unnecessary headings, repetition, and process narration.

