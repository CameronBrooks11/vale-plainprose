# Rationale

What each rule is for, what it rests on, and why some popular rules are left
out. The README covers use.

## What the style is for

PlainProse flags padding in technical writing: words that add effort for the
reader and no information. A finding is a prompt to reread the sentence. It is
never a judgment about who or what wrote the text. Detectors that judge
authorship misclassify writers unevenly, non-native English writers most of all
[Liang 2023], and the words that mark machine output change once people notice
them [Geng 2025]. A rule here names a writing defect, and the defect is the same
whoever wrote it.

## How a rule gets in

A rule ships when:

1. It names one defect, in its comment and its message.
2. Its basis is stated below as **evidence** (a study supports it),
   **convention** (style guides agree on it) or **house preference** (this style
   chooses it).
3. `fixtures/bad.md` has a line it must flag, and `fixtures/good.md` has a
   near-miss it must pass. `test.sh` fails if either is missing.
4. It has been run over real text, and a sample of its findings has been read.
   The figures below come from about 716,000 words of documentation, research
   writing, notes and commit messages across six repositories, with up to 20
   findings sampled per rule.
5. It starts as a warning. A repository promotes a rule to an error once its own
   text passes it.

A word or phrase joins a list only after it has turned up in real text. A rule
that flags sound prose gets narrowed here, with a new near-miss in `good.md`.

## The rules

<!-- The table and the notes below quote what each rule flags. -->
<!-- vale off -->

| Rule | Defect | Basis | Sampled: real problem | Known misses |
| --- | --- | --- | --- | --- |
| `EmDashDensity` | More than one em dash in a paragraph | House preference | Flagged by definition | A paired parenthetical dash counts as two. In Markdown, a blockquote counts as a paragraph and list items are not checked: in a sample of 20 list-item findings, 17 were field separators ("Author 2007 — Title — DOI") that read fine. In plain text, a whole list counts as one paragraph. A run of dashes, such as a separator line, is not counted. Does not run on LaTeX. |
| `ContrastNot` | An "X, not Y" formula stated as insight: "Readiness is a gate, not a step." | House preference | 9 of 20 (3 unclear) | About half its matches are real distinctions between two concrete things: "a command runner, not a build system". No pattern separates the two. Read each one. It also misses the formula after a verb other than "be": "adds emphasis, not information". |
| `WorthPhrases` | Announcing importance: "worth noting" | Convention | 6 of 7 | Text that quotes the phrase as a rule. |
| `HollowAdverbs` | Emphasis with no information: "genuinely", "truly" | Convention | about 15 of 20 | "only if truly shared", where the adverb sets a condition. |
| `StockPhrases` | Clichés: "a testament to", "in the realm of" | Convention | 1 of 1 | |
| `Hedging` | Stacked or evaluative hedges: "could potentially", "arguably" | Convention | 5 of 7 (2 unclear) | "arguably" when weighing hypotheses. |
| `ThroatClearing` | Openers about the text: "it is important to note" | Convention | no findings in the sample | |
| `WordyPhrases` | A long phrase with a short equivalent: "utilize", "in order to" | Evidence | 17 of 20 | Quotations of someone else's text. |

**WordyPhrases.** Oppenheimer [2006] tested needless long words directly, and
the paper's title gives its finding: "problems with using long words
needlessly". The list holds only substitutions that mean the same thing.

**Hedging.** A hedge often carries meaning: in scientific writing it marks how
far a claim reaches [Hyland 1996]. The rule therefore flags only hedges stacked
on another qualifier ("could potentially") or used to hold back from an
evaluation ("arguably"). "May", "suggests" and "appears to" are not flagged.

**StockPhrases.** Some words, "delve" among them, rose sharply in scientific
abstracts once language models came into use [Kobak 2025], and some of them
then fell [Geng 2025]. Such a word is a choice of vocabulary
that marks no defect on its own, and a list of them goes stale. The rule lists multi-word clichés, which fill space in
any writer's prose.

**ContrastNot.** It looks for the aphorism shape: an article on both sides ("is
a gate, not a step") or "not just". Plain contrasts of a participle or adjective
("copied, not synced") pass. It narrowed from 194 findings to 71 on the sample
above, and it stays the rule that most needs a reader's judgment.

<!-- vale on -->

## Left out, and why

| Candidate | Why it is not a rule |
| --- | --- |
| Passive voice | In a controlled test, readers understood passive texts no worse than active ones, and rated passive sentences slightly easier [Millar 2019]. In methods sections the passive often puts the right thing first: "Samples were stored at 4 °C." |
| Readability scores, sentence-length caps | Length stands in for difficulty without measuring it. A long sentence can be clear and a short one obscure. |
| Single words associated with language models | See StockPhrases: association with machine output marks no defect, and the list drifts [Kobak 2025; Geng 2025]. |
| Participial clauses, nominalizations | Language models do use some constructions at different rates from people [Reinhart 2025]. That shows a difference in style. It does not show that a given match is a defect, and both constructions are common in sound technical prose. |

## References

<!-- Titles are quoted as published. -->
<!-- vale off -->

- Geng, M., & Trotta, R. (2025). Human-LLM coevolution: Evidence from academic
  writing. _Findings of ACL 2025_. <https://doi.org/10.18653/v1/2025.findings-acl.657>
- Hyland, K. (1996). Talking to the academy: Forms of hedging in science
  research articles. _Written Communication_, 13(2).
  <https://doi.org/10.1177/0741088396013002004>
- Kobak, D., González-Márquez, R., Horvát, E. Á., & Lause, J. (2025). Delving
  into LLM-assisted writing in biomedical publications through excess
  vocabulary. _Science Advances_, 11(27). <https://doi.org/10.1126/sciadv.adt3813>
- Liang, W., Yuksekgonul, M., Mao, Y., Wu, E., & Zou, J. (2023). GPT detectors
  are biased against non-native English writers. _Patterns_, 4(7).
  <https://doi.org/10.1016/j.patter.2023.100779>
- Millar, N., & Budgell, B. S. (2019). The passive voice and comprehensibility
  of biomedical texts: An experimental study with 2 cohorts of chiropractic
  students. _Journal of Chiropractic Education_, 33(1).
  <https://doi.org/10.7899/JCE-17-22>
- Oppenheimer, D. M. (2006). Consequences of erudite vernacular utilized
  irrespective of necessity: Problems with using long words needlessly.
  _Applied Cognitive Psychology_, 20(2). <https://doi.org/10.1002/acp.1178>
- Reinhart, A., Markey, B., Laudenbach, M., Pantusen, K., Yurko, R., Weinberg,
  G., & Brown, D. W. (2025). Do LLMs write like humans? Variation in grammatical
  and rhetorical styles. _PNAS_, 122. <https://doi.org/10.1073/pnas.2422455122>
