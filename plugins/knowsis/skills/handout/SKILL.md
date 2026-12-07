---
name: handout
description: "Turns a lecture PDF and past papers into a GoodNotes follow-along handout: one page per topic in slide order, cited bullets, tape targets, Mermaid diagrams where they help, past-paper (AC) items with an upside-down key, and a drama hook from a sourced list. Use when someone asks for a handout, lecture notes, a study sheet or pre-lecture material from lecture slides."
---

# Handout Pro Max (Knowsis)

Follow `references/PROMPT.md` exactly. It is the full, tested procedure; the rules below come on top of it.

The drama list is `references/episodes.tsv`; the interactive study layer is `references/study/`.

## Knowsis rules

- Accuracy outranks coverage: every fact cites its slide, page or timestamp. Never invent a past-paper item, answer key, hook, citation or number.
- Before you hand anything over, run an independent check: give a fresh subagent, or a model from another family if one is available, only each claim and the slide, page or timestamp it cites, never your own reasoning. List what it marks contradicted or unsupported as flags, with severity, for the person to review.
- Publish or push nothing until the person has reviewed every high-severity flag.

## Source

`references/PROMPT.md` comes from KAOPUNnawit/lecture-handout-prompt at commit c880ba46791c27c464c28ac0659be18bd4c79e81 (2026-12-04), as listed in prompts/PROVENANCE.md of KAOPUNnawit/knowsis.
