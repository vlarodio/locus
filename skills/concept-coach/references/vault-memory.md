# Vault memory

Use a local Markdown or Obsidian vault as the learner's knowledge base when they name one.

## Locate

- Use the path the learner gives. If unknown, ask once.
- Read only that folder. Never write outside it.

## Graph

- A note is a node; a `[[wikilink]]` or Markdown link to a note is an edge.
- Links under `## Требует` are directed prerequisites: the listed note comes first.
- Any other link only means "related". Notes and links can be stale or wrong; check the note before relying on it.

## Reading

- Start from the goal note, or from an index note if the learner has one.
- Search with `rg`/`find`; open only relevant notes.
- Skip `.obsidian/`, `.trash/`, `.git/`, attachments, and binaries.
- Resolve links by note name; check duplicates, aliases, and broken links.

## Route

- Recurse through `## Требует` from the goal; order prerequisites first.
- Show the route and wait for approval before teaching.

## Writing

- Read-only by default.
- Edit an existing note only when the learner explicitly asks.
- Create a note only after asking. Never touch `.obsidian/`.
- Link new notes to their prerequisites and, if one exists, the index.

## New notes

Start every new note with the learner's header, rendered in exactly this format:

```markdown
DD-MMMM-YYYY Weekday HH:mm:ss
***
Внутренние ссылки:
[[]] 

`Теги:`
#, #
***

## Требует
- [[prerequisite]]

## Idea
<claim in one or two sentences>

## Why it follows
<reasoning from the prerequisites>

## Checks
<questions that test the connection, answers kept out>

## Source
<book, page, session, link>
```

`DD-MMMM-YYYY` is the zero-padded day, the full English month name, and the year (for example `09-December-2026`). `Weekday` is the full English weekday (for example `Wednesday`), and `HH:mm:ss` is 24-hour time with seconds.

## State

- Prefer `learning-notes.md` in the workspace for session state.
- If the learner allows it, use a state note in the vault instead.
- If nothing can be stored, keep the state in the conversation and tell the learner.
- When state is stored, update it after every learner response, before the next message.
