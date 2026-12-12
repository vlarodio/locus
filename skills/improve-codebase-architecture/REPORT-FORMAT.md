# Report format

The architecture review is a single Markdown file in a mounted workspace folder (see SKILL.md for the path). Diagrams are fenced `mermaid` blocks, which Obsidian and GitHub render; use plain text/ASCII for the diagrams Mermaid lays out badly.

## Structure

````markdown
# Architecture review for <repo>

<date>

Legend: node = module; dashed edge = seam; red edge = leakage; dark-filled node = deep module.

## Candidates

### 1. <short title of the deepening>

**Strength:** Strong · **Dependencies:** in-process

**Files:** `src/...`, `src/...`

**Before**

```mermaid
flowchart LR
  ...
```

**After**

```mermaid
flowchart LR
  ...
```

**Problem:** one sentence.

**Solution:** one sentence.

**Wins:**
- Tests hit one interface
- Pricing stops leaking across the seam

**ADR:** optional one line.

---

### 2. ...

## Top recommendation

**<name>** — one sentence on why. See candidate N.
````

## Rules

- One section per candidate. Keep prose sparse; the diagrams carry the content.
- Every candidate has a before/after. Use Mermaid for graphs, flows, and sequences; use ASCII blocks for mass diagrams, cross-sections, and call-graph collapse when Mermaid fights the layout.
- Strength is one of `Strong`, `Worth exploring`, `Speculative`. Dependencies: `in-process`, `local-substitutable`, `ports & adapters`, `mock`.
- Wins are short bullets (≤6 words) that name the gain in `codebase-design` terms (locality, leverage, interface shrinks).
- Problem and solution are one sentence each.
- End with a Top recommendation linking to the chosen section.

## Diagram patterns

- **Mermaid graph / flowchart** — dependencies and call flow. Colour leakage edges red and the deep module dark with `classDef`.
- **Sequence** — "before: 6 round-trips; after: 1".
- **Cross-section (ASCII)** — stack layers; before: 6 thin layers each doing nothing; after: 1 thick band with the consolidated responsibility.
- **Mass diagram (ASCII)** — two rectangles per module, interface vs implementation: before nearly equal height (shallow), after interface short and implementation tall (deep).
- **Call-graph collapse (ASCII)** — a nested call tree vs one box with the now-internal calls faded inside.

## Tone

Plain, concise, no hedging. Nouns and verbs come from the `codebase-design` skill:

**Use exactly:** module, interface, implementation, depth, deep, shallow, seam, adapter, leverage, locality.

**Never substitute:** component, service, unit (for module) · API, signature (for interface) · boundary (for seam) · layer, wrapper (for module, when you mean module).
