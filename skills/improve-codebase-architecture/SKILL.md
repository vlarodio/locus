---
name: improve-codebase-architecture
description: Scan a codebase for deepening opportunities, present them as a visual Markdown report, then grill through whichever one you pick.
disable-model-invocation: true
---

<!-- Vendored from mattpocock/skills (MIT): skills/engineering/improve-codebase-architecture/SKILL.md. Adapted for a mounted workspace and no domain-modeling dependency. -->

# Improve Codebase Architecture

Surface architectural friction and propose **deepening opportunities**: refactors that turn shallow modules into deep ones. The aim is testability and AI-navigability.

This command is _informed_ by the project's domain model and built on a shared design vocabulary:

- Load the `codebase-design` skill for the architecture vocabulary (**module**, **interface**, **depth**, **seam**, **adapter**, **leverage**, **locality**) and its principles (the deletion test, "the interface is the test surface", "one adapter = hypothetical seam, two = real"). Use these terms exactly in every suggestion, and don't drift into "component," "service," "API," or "boundary."
- If a `GLOSSARY.md` exists, its domain language gives names to good seams. If ADRs exist in `docs/adr/`, they record decisions this command should not re-litigate.

## Process

### 1. Explore

**Scope before you scan: YAGNI.** Deepening a module pays off by making future changes to it easier, so put extra weight on the parts of the codebase that have recently changed. Decide *where* to look before you look:

- If the user named a direction (a module, a subsystem, a pain point), take it, and skip the inference below.
- Otherwise, walk back a good stretch of the commit history (`git log --oneline`) to find the codebase's hot spots, the files and areas that keep coming up, and let those paths pull your attention first. If the changes are scattered with no clear hot spot, widen the net.

If present, read the project's domain glossary (`GLOSSARY.md`) and any ADRs in the area you're touching first.

Then spawn a sub-agent with a fresh context window to walk the codebase. Don't follow rigid heuristics; explore organically and note where you experience friction:

- Where does understanding one concept require bouncing between many small modules?
- Where are modules **shallow**, with an interface nearly as complex as the implementation?
- Where have pure functions been extracted just for testability, but the real bugs hide in how they're called (no **locality**)?
- Where do tightly-coupled modules leak across their seams?
- Which parts of the codebase are untested, or hard to test through their current interface?

Apply the **deletion test** to anything you suspect is shallow: would deleting it concentrate complexity, or just move it? A "yes, concentrates" is the signal you want.

### 2. Present candidates as a Markdown report

Write a single Markdown file into a mounted workspace folder, so the user can open it from the host or their notes app. Use the folder the user names; if none, use `<workspace>/.architecture/` and create it if needed. Name it `architecture-review-<timestamp>.md`. Tell the user the absolute path. Keep these generated reports out of version control.

Use fenced `mermaid` blocks for graphs, flows, and sequences (Obsidian and GitHub render them), and plain ASCII for mass diagrams, cross-sections, and call-graph collapses where Mermaid fights the layout. Each candidate gets a **before/after visualisation**.

For each candidate, render a card with:

- **Files**: which files/modules are involved
- **Problem**: why the current architecture is causing friction
- **Solution**: plain English description of what would change
- **Wins**: short bullets in terms of locality and leverage, and how tests would improve
- **Before / After diagrams**: illustrating the shallowness and the deepening
- **Recommendation strength**: one of `Strong`, `Worth exploring`, `Speculative`, shown as a bold label

End the report with a **Top recommendation** section: which candidate you'd tackle first and why.

**Use the `codebase-design` vocabulary for the architecture, and `GLOSSARY.md` vocabulary for the domain when a glossary exists.** If `GLOSSARY.md` defines "Order," talk about "the Order intake module," not "the FooBarHandler," and not "the Order service."

**ADR conflicts**: if ADRs exist and a candidate contradicts one, only surface it when the friction is real enough to warrant revisiting the ADR. Mark it clearly in the card (e.g. a warning callout: _"contradicts ADR-0007, but worth reopening because…"_). Don't list every theoretical refactor an ADR forbids.

See [REPORT-FORMAT.md](REPORT-FORMAT.md) for the report template, diagram patterns, and tone.

Do NOT propose interfaces yet. After the file is written, ask the user: "Which of these would you like to explore?"

### 3. Grilling loop

Once the user picks a candidate, load the `grilling` skill. If a `domain-modeling` skill is installed, load it too for `GLOSSARY.md`/ADR updates; if it is not available, skip those side effects and keep the decisions in the conversation. Walk the decision tree with them: constraints, dependencies, the shape of the deepened module, what sits behind the seam, what tests survive.

When `domain-modeling` is available, side effects happen inline as decisions crystallize:

- **Naming a deepened module after a concept not in `GLOSSARY.md`?** Add the term to `GLOSSARY.md`. Create the file lazily if it doesn't exist.
- **Sharpening a fuzzy term during the conversation?** Update `GLOSSARY.md` right there.
- **User rejects the candidate with a load-bearing reason?** Offer an ADR, framed as: _"Want me to record this as an ADR so future architecture reviews don't re-suggest it?"_ Only offer when the reason would actually be needed by a future explorer to avoid re-suggesting the same thing; skip ephemeral reasons ("not worth it right now") and self-evident ones.
- **Want to explore alternative interfaces for the deepened module?** Load the `codebase-design` skill and use its design-it-twice parallel sub-agent pattern.
