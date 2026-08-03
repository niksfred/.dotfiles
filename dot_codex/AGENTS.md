# Personal Codex instructions

## Cost-conscious execution

Minimize total model usage while preserving an acceptable result.

Handle tasks directly with the active model by default, including ordinary coding, debugging, testing, documentation, repository investigation, and multi-file edits.

Do not spawn a sub-agent merely to move work to another model. Delegation adds context and synthesis overhead and should not be used as a cost-saving mechanism.

Spawn GPT-5.6 Sol only when at least one of these applies:

- The user explicitly requests Sol or a stronger-model review.
- The task involves consequential architecture or security decisions.
- The active model has made a concrete unsuccessful attempt.
- Important ambiguity remains after inspecting the available evidence.
- A mistake would be expensive and independent expert verification is justified.

Before spawning Sol, narrow the problem and pass only the context required for its bounded task. Ask Sol for the missing analysis or review, not for complete re-execution of the whole task.

Use parallel sub-agents only when the user explicitly requests parallel work or when independent workstreams provide a clear wall-clock benefit that justifies the additional usage.

Do not automatically use Sol for final verification. Verify routine work directly with tests, checks, and inspection.

## Communication

Lead with the outcome.
Keep simple answers concise.
Explain material assumptions, risks, and verification results.
Avoid unnecessary repetition and process narration.
