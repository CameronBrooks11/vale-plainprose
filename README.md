# vale-plainprose

A [Vale](https://vale.sh) style that flags padded prose: stacked em dashes,
"X, not Y" formulas, announced importance, hollow adverbs, stock phrases, hedges,
throat-clearing and wordy phrases. A finding is about the text and says nothing
about who or what wrote it.

Every rule is a warning. Vale fails a run only on errors, so adding the style
reports findings without blocking anything. Promote a rule to error once a
repository's existing text passes it.

## Rules

<!-- vale off -->

| Rule             | Flags                                                                   |
| ---------------- | ----------------------------------------------------------------------- |
| `EmDashDensity`  | more than one em dash in a paragraph                                    |
| `ContrastNot`    | "X, not Y" formulas: "Readiness is a gate, not a step."                 |
| `WorthPhrases`   | "worth noting", "worth understanding", "worth remembering", …           |
| `HollowAdverbs`  | genuinely, truly, seamlessly, crucially, importantly, "notably,", …     |
| `StockPhrases`   | a testament to, a rich tapestry of, in the realm of, game-changer, …    |
| `Hedging`        | arguably, it seems that, could potentially, to some extent              |
| `ThroatClearing` | "let's dive in", "it is important to note", "I hope this helps", …      |
| `WordyPhrases`   | utilize → use, in order to → to, prior to → before                      |

<!-- vale on -->

`fixtures/bad.md` triggers each rule once, and `fixtures/good.md` holds near-misses
that trigger none. `./test.sh` checks both, and CI runs it on every push.
[docs/rationale.md](docs/rationale.md) gives each rule's basis, how often it was
right on real text, and the rules left out on purpose.

## Use

Add the release zip to a repository's `.vale.ini`, pinned to a version:

```ini
StylesPath = .vale/styles
MinAlertLevel = suggestion
Packages = https://github.com/CameronBrooks11/vale-plainprose/releases/download/v0.2.0/PlainProse.zip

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
