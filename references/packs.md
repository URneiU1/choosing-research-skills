# The packs in detail

Figures below were read from the GitHub API on 2026-08-16. Stars move; the
structural observations are the durable part.

| Pack | Stars | Licence | Repo size | Ships code? |
|---|---|---|---|---|
| `Imbad0202/academic-research-skills` | 42.7k | **NOASSERTION** | 21 MB | yes, mostly repo CI |
| `Yuan1z0825/nature-skills` | 35.4k | Apache-2.0 | 39 MB | yes, substantial |
| `K-Dense-AI/scientific-agent-skills` | 33.6k | MIT | **241 MB** | yes, the point of it |
| `WUBING2023/PaperSpine` | 4.8k | MIT | 42 MB | yes, gate scripts |
| `Boom5426/Nature-Paper-Skills` | 435 | MIT | 1.1 MB | barely |
| `bahayonghang/academic-writing-skills` | 416 | **none** | 25 MB | yes, ~1.5 MB Python |
| `ykdojo/paper-search` | 50 | MIT | 10 KB | yes, tiny |

Two licence warnings. `academic-research-skills` is NOASSERTION, meaning GitHub
could not identify a standard licence — read its terms before reusing anything.
`academic-writing-skills` ships **no licence file at all**, so default copyright
applies: you may use it as published, but do not vendor its content into your
own project.

---

## K-Dense-AI/scientific-agent-skills

The biology and chemistry pick, and the only one here that is primarily a
scientific tooling library rather than a writing aid. 148 skills across roughly
78 databases: AlphaFold, Boltz and Chai for structure; BioPython, BLAST and
gget for sequences; scanpy/anndata, cellxgene and Arboreto for single cell;
cobrapy for metabolic models; deeptools and Borzoi for genomics.

**Cost:** the repository is about 241 MB. Install selectively rather than
wholesale if disk or clone time matters.

**Do not confuse it with `K-Dense-AI/claude-scientific-writer` (2.2k stars).**
That is a distribution shell around this library plus marketing: its headline
"real-time literature search" needs a paid Parallel key, its image generation
needs OpenRouter, and its own writing skill states that its reference checker
validates syntax "without network resolution" — while the README advertises
"verified citations". Install the library.

## Yuan1z0825/nature-skills

19 skills built on Nature-family submission rules. The strongest parts are
concrete: `validate_figure.py` is 752 lines of dependency-free checks covering
colormaps, mathtext glyph floors and backend exclusivity, and `audit_pdf_text.py`
inspects the output PDF's font operators to catch sub-5pt glyphs that
matplotlib's `fontsize` will not reveal. Its `main-text-discipline.md` — an
eight-class table for deciding what belongs in the main text versus supplementary
— is the single best writing document in the ecosystem.

Its diction guidance is corpus-derived rather than invented: across 20 open-access
Nature Communications papers, `However` appears 51 times and `Moreover` 4, and
`significantly` appears zero times.

**Weakness:** `nature-writing` and `nature-polishing` duplicate around 22 fragment
pairs that have already drifted — sentence-length rules differ between copies.
Install one. Evals cover only 5 of 19 skills, and the two prose skills, which are
hardest to verify, have none.

## Boom5426/Nature-Paper-Skills

Small and dense. Its router refuses to treat "improve my manuscript" as a task:
a request names a goal, not a layer, and a paragraph whose scientific role is
wrong should never be polished. Four layers — structure, prose, passage logic,
sentence — each with stop rules.

Its `claim-source-verification` carries the calibration data everyone else lacks:
for one review manuscript, 139 proposed sources were checked and 55 rejected,
**none of them fabricated**. An existence check would have passed all 139. It
also names eight recurring traps, including a derived value quoted as if measured
and one team's choice reported as the field's convention.

**Weakness:** almost no scripts. The chain discipline is honour-system, and its
install-set split means the router can point at skills you did not install.

**Install note:** the documented method is `curl … | bash`. Download and read the
script first.

## Imbad0202/academic-research-skills

The largest by stars. Four top-level skills, 37 agents, over 1,000 eval files.

The part worth having regardless of whether you install it is
`ai_research_failure_modes.md`, derived from Lu et al. 2026 in *Nature*. Seven
modes with detection questions, of which the sharpest is "bug reframed as novel
insight": search the draft for *surprisingly*, *unexpectedly*, *counterintuitively*,
and if no literature supports the opposite, the surprise may be a bug.

**Weakness:** SKILL.md files run 36–50 KB, roughly 13k tokens each, and there are
four. Most of its 569 scripts are repository CI checks rather than user tools, and
issue numbers leak into filenames. Install as a plugin, invoke deliberately.

## bahayonghang/academic-writing-skills

Six skills for work on an existing draft: `latex-paper-en`, `latex-thesis-zh`,
`typst-paper`, `paper-audit`, `bib-search-citation`, `cover-letter`. Around
1.5 MB of Python with 77 test files and per-skill eval sets.

Its central idea is worth adopting even if you never install it: every finding is
tagged `[Script]` or `[LLM]`, and a rule engine may never claim it verified
meaning — `Meaning-Check: PRESERVED` is a proposal for the author to check, never
a fact. Its quote verifier is one line of substance, `quote in full_text`, and it
exits non-zero unless every quote resolves, which kills invented quotations.

Best-in-class for Chinese theses: GB/T 7714 type codes, the 2015 to 2025
transition (GB/T 7714-2025 took effect 2026-07-01), and advice that branches on
whether the defence falls before or after that date.

**Scope:** improves existing drafts. It does not write papers.

## ykdojo/paper-search

10 KB, does one thing: search OpenAlex by keyword or DOI across 250M works with
no API key. Worth installing because it is nearly free to keep around.

## URneiU1/verifying-citations

Checks whether cited works exist, against DBLP, OpenAlex and Crossref together.
DBLP is the reason it exists: Crossref and OpenAlex do not usefully index NeurIPS,
NAACL or ACL proceedings, and without DBLP a real BERT citation is reported as
fabricated. Refuses to report anything as fabricated while a database is
unreachable. Zero dependencies.

**Limits:** thin coverage for humanities, law, books and non-English venues, and
it does not attempt claim support.

---

## Packs deliberately not recommended

`serenakeyitan/citation-check-skill` (228 stars) contains a LICENSE, a README, a
541-line SKILL.md and a JSON schema — **no scripts of any kind**. It asserts
"deterministic verification, same input, same output" and enforces it with prose,
leaving the model that hallucinates references as the only thing checking them.
Its schema is built for slide decks and requires a `slide_number` per item, so a
bibliography cannot be expressed in it, and its numeric rule flags correct
significant-figure rounding as an error. A checker whose only mechanism is the
model is worse than none, because it launders a hallucination into "Verified".

`Norman-bury/research-writing-skill` (3k stars) devotes a 146-line skill to
verification discipline — "claiming completion without verification is
dishonest" — while shipping no citation validator, and its two quality gates are
PowerShell-only, so they cannot run on macOS at all.
