---
name: choosing-research-skills
description: Use when setting up an agent for academic or scientific work and deciding which research skill packs to install, when a researcher asks which of the many paper-writing skills is worth using, when an installed pack gives shallow or wrong-field results, or when agent context is being consumed by research packs that are always loaded.
---

# Choosing Research Skills

## Overview

There are dozens of published research and paper-writing skill packs, several
with tens of thousands of stars. They vary enormously in what they actually
ship, and **star count does not track usefulness** — several of the most starred
carry community-growth material, and one widely installed citation checker
contains no code at all.

This skill routes a researcher to the right pack for their task and field, and
installs it with a verified command. **It contains none of their content and
replaces none of them.**

## The filter that matters

Measured on this ecosystem: a modern model already writes a competent Related
Work section, already gives a rigorous reviewer critique, and already catches
fabricated references when asked directly. Packs whose substance is prose
telling the model *how to write* therefore add little.

**Prefer packs that ship executable tooling** — scripts, database queries,
validators, gates. That is the axis along which these packs actually differ.

## Route by task

| Task | Pack | Why this one |
|---|---|---|
| Bioinformatics and computational biology: sequence alignment, structure prediction, single-cell, pathways | `K-Dense-AI/scientific-agent-skills` | 148 skills over ~78 databases: AlphaFold, BioPython, BLAST, scanpy/anndata, cellxgene, ESM, cobrapy. Real tooling, not writing advice. |
| Figures for a submission; Nature-family house style; statistics reporting | `Yuan1z0825/nature-skills` | `validate_figure.py` runs 21 dependency-free checks, and audits the output PDF for sub-5pt glyphs. Nothing else comes close on figures. |
| Deciding what belongs in the main text vs supplementary; fixing a draft whose argument is wrong | `Boom5426/Nature-Paper-Skills` | A layer model that refuses to polish a paragraph whose scientific role is wrong. Best methodology, few scripts. |
| Full pipeline from topic to submission; auditing for AI-research failure modes | `Imbad0202/academic-research-skills` | Its seven-mode AI research failure checklist is the best single artifact in the ecosystem. Heavy — see context cost. |
| Polishing an existing draft: LaTeX or Typst, GB/T 7714, de-AI editing, submission gates | `bahayonghang/academic-writing-skills` | ~1.5 MB of Python with 77 tests. Post-writing only; it does not draft. |
| Checking whether cited works exist and the metadata is right | `URneiU1/verifying-citations` | Cross-checks DBLP, OpenAlex and Crossref. DBLP matters: without it, NAACL and NeurIPS papers get reported as fabricated. |
| Finding papers by keyword or DOI | `ykdojo/paper-search` | OpenAlex, 250M works, no API key. |

**Computer science plus biology** is the common cross-disciplinary case: install
`scientific-agent-skills` for the biology tooling and `verifying-citations` for
the CS half, then one writing pack. Do not install three writing packs.

## Installing

```bash
bash scripts/install_packs.sh --list
bash scripts/install_packs.sh bio-tooling citations
```

The script prints every command before running it and touches nothing without
`--yes`. Most packs install through `npx skills` (Node 18+). Read
`references/packs.md` before installing anything large.

## Pitfalls

These are verified, and each one costs real time if missed.

1. **Install the upstream K-Dense pack, not the writer shell.**
   `K-Dense-AI/claude-scientific-writer` is a distribution wrapper whose core
   features need paid Parallel and OpenRouter keys. `scientific-agent-skills`
   is the actual library.
2. **Do not install `nature-writing` and `nature-polishing` together.** They
   duplicate roughly 22 fragment pairs which have already drifted apart —
   sentence-length rules differ between the two copies. Pick one.
3. **ARS is expensive to keep loaded.** Its SKILL.md files run 36–50 KB each,
   roughly 13k tokens apiece. Install it as a plugin and invoke it deliberately;
   do not leave four of them resident.
4. **`Boom5426/Nature-Paper-Skills` installs via `curl | bash`.** Download the
   script, read it, then run it. `install_packs.sh` does exactly that and will
   not pipe a remote script into a shell.
5. **`gh skill` needs GitHub CLI 2.90.0 or newer.** On older versions the
   subcommand does not exist; use `npx skills` instead.
6. **A pack outside its field is worse than none.** DBLP-backed verification is
   authoritative for computer science and thin for humanities; Nature-family
   style rules are wrong for an ACM conference.

## What none of them do

Be honest with the researcher about the residual gap. No pack in this list
checks whether a source *supports the claim cited from it* — existence checks
and metadata checks both pass a real paper that says something different. In one
measured audit, 55 of 139 proposed sources were rejected on those grounds and
none of them was fabricated. That work stays human.

## Common mistakes

- Installing four packs at once, then wondering why the agent contradicts itself:
  the packs disagree with each other on em-dashes, section counts and hedging.
- Choosing by star count. The 228-star citation checker ships zero scripts; the
  416-star polishing pack ships 1.5 MB of tested Python.
- Installing a full-pipeline orchestrator for a one-off task like fixing a
  bibliography.
- Leaving a pack installed after the project ends. Uninstall; context is finite.

See `references/packs.md` for what each pack contains, its licence, and its
known weaknesses.
