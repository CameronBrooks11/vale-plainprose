# Changelog

## Unreleased

- `EmDashDensity` no longer checks list items. In a sample of 20 list-item
  findings from 0.3.0, 17 were field separators such as "Author 2007 — Title —
  DOI" that read fine. Blockquotes still count, and a separator line still does
  not. On the pilot sample its alerts fell from 403 to 286.

## 0.3.0

- The `HollowAdverbs` message no longer uses the "X, not Y" formula it would flag in prose.
- `EmDashDensity` counts list items and blockquotes as paragraphs, which it
  skipped before, and no longer counts a run of em dashes such as a separator
  line. On the pilot sample its alerts rose from 280 to 403, all in Markdown docs.
- The README notes that `ContrastNot` and `EmDashDensity` do not run on LaTeX.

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
