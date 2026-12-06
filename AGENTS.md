# AGENTS.md

A Vale style, `PlainProse/`, released as a zip on each `v*` tag. Repositories pin
a release in their `.vale.ini`, so a rule name is a public contract: renaming or
removing one is a breaking change and goes in `CHANGELOG.md`.

## Commands

- `just test`: each rule fires on its line in `fixtures/bad.md`, and nothing fires
  on `fixtures/good.md`.
- `just check`: this repo's own Markdown passes its own style.

Run both before every commit. CI runs the same two checks.

## Changing a rule

Follow the admission rules in [docs/rationale.md](docs/rationale.md):

- A rule names one defect.
- A new rule needs a line in `bad.md`, a near-miss in `good.md`, and a line in
  the `expected` list in `test.sh`.
- A rule that flags sound prose is narrowed here, with the sound sentence added
  to `good.md`.
- Add a word or phrase only after it has turned up in real text.
- Every rule ships as a warning.

Text that quotes a flagged phrase on purpose goes between `<!-- vale off -->` and
`<!-- vale on -->`.
