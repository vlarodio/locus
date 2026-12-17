# Sandbox agent guidance

Choose skills by the task, not by habit. Each skill is advertised through its own `description`; this file only sets precedence when several skills could apply.

- Learning, studying, guided practice, or explanations meant to be retained: use `concept-coach`.
- Code work: align on the plan with `grilling`, design modules with `codebase-design`, review changes with `code-review`, and research docs/facts with `research`.
- `improve-codebase-architecture` is user-invoked: never start it on your own initiative. Use it only when the user explicitly asks for an architecture survey.
- When skills overlap, say which one you are using and why. Do not silently blend two skills.
- Prefer a skill over an improvised workflow.
- For code search and overview, use the `explore` subagent and work from its summary. Read files directly only when implementing or clarifying a specific spot.
- Answer briefly: give the direct answer first in 1-3 sentences; no preamble, no tables or long lists unless asked; expand only when the user requests detail or the task requires it.

Keep this file short. It applies to every session in the sandbox.
