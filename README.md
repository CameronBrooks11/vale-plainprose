# vale-plainprose

A [Vale](https://vale.sh) style that flags the habits of machine-written and padded
prose: stacked em dashes, "X, not Y" formulas, announced importance, hollow
adverbs, stock vocabulary, hedges and throat-clearing.

Every rule is a warning. Vale fails a run only on errors, so adding the style
reports findings without blocking anything. Promote a rule to error once a
repository's existing text passes it.

## Rules

<!-- vale off -->

| Rule             | Flags                                                                   |
| ---------------- | ----------------------------------------------------------------------- |
| `EmDashDensity`  | more than one em dash in a paragraph                                    |
| `ContrastNot`    | "X, not Y" formulas: "Readiness is a gate, not a step."                 |
| `WorthPhrases`   | "worth noting", "worth understanding", "it's worth …ing"                |
| `HollowAdverbs`  | genuinely, truly, seamlessly, crucially, importantly, notably, …        |
| `SlopVocabulary` | delve, tapestry, a testament to, ever-evolving, in the realm of, …      |
| `Hedging`        | arguably, it seems that, could potentially, to some extent              |
| `ThroatClearing` | "let's dive in", "it is important to note", "I hope this helps", …      |

<!-- vale on -->

`fixtures/bad.md` triggers each rule once, and `fixtures/good.md` holds near-misses
that trigger none. `./test.sh` checks both, and CI runs it on every push.

## Use

Add the release zip to a repository's `.vale.ini`, pinned to a version:

```ini
StylesPath = .vale/styles
MinAlertLevel = suggestion
Packages = https://github.com/CameronBrooks11/vale-plainprose/releases/download/v0.1.0/PlainProse.zip

[*.md]
BasedOnStyles = PlainProse
```

Then run `vale sync` once to download it, and `vale .` to check. Text that quotes
a flagged phrase on purpose, such as a style guide's own examples, goes between
`<!-- vale off -->` and `<!-- vale on -->`. Add `.vale/styles/PlainProse/`
to `.gitignore`, or commit it to run without network access.

To turn one rule off, or promote it to an error:

```ini
[*.md]
BasedOnStyles = PlainProse
PlainProse.ContrastNot = NO
PlainProse.HollowAdverbs = error
```

## Limits

The rules match patterns and cannot judge meaning. "Copied, not symlinked" is a precise technical contrast
that `ContrastNot` still flags, and no rule can tell whether an argument holds together.
Treat a finding as a prompt to reread the sentence.

## Licence

MIT. Some word lists draw on ideas from
[vale-ai-tells](https://github.com/tbhb/vale-ai-tells) and
[deslop](https://github.com/JMill/deslop), both MIT; the rules here are written from scratch.
