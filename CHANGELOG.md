# Changelog

## Unreleased

- The `HollowAdverbs` message no longer uses the "X, not Y" formula it would flag in prose.

## 0.2.0

Rules narrowed after a run over real text; see [docs/rationale.md](docs/rationale.md).

<!-- vale off -->

- **Breaking:** `SlopVocabulary` is renamed `StockPhrases`. A `.vale.ini` that names
  `PlainProse.SlopVocabulary` must use the new name. Single words such as "delve"
  are no longer flagged; `tapestry` is now `a tapestry of` or `a rich tapestry of`.
- `WordyPhrases` is new: utilize, in order to, prior to.
- `ContrastNot` flags only the aphorism shape: an article on both sides, or
  "not just". "Copied, not synced" passes.
- `WorthPhrases` no longer flags "it is worth reading" and similar advice.
- `HollowAdverbs` flags "notably" only as "notably,".

<!-- vale on -->

## 0.1.0

First release: seven rules, all warnings.
