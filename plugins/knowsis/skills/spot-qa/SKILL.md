---
name: spot-qa
description: "Builds a printable spot-test PDF that alternates each station's question page with its answer page, explanation, connection map and matching handout screenshot. Use when someone has a spot-test question file and answer key and wants a study PDF."
---

# Spot test question and answer PDF (Knowsis)

Follow `references/PROMPT.md` exactly. It is the full, tested procedure; the rules below come on top of it.

## Knowsis rules

- Accuracy outranks coverage: every fact cites its slide, page or timestamp. Never invent a past-paper item, answer key, hook, citation or number.
- Before you hand anything over, run an independent check: give a fresh subagent, or a model from another family if one is available, only each claim and the slide, page or timestamp it cites, never your own reasoning. List what it marks contradicted or unsupported as flags, with severity, for the person to review.
- Publish or push nothing until the person has reviewed every high-severity flag.

## Source

`references/PROMPT.md` comes from KAOPUNnawit/demo-spot-qa-prompt at commit 1364775c22ac1700737b74d5645edcd263275928 (2026-12-02), as listed in prompts/PROVENANCE.md of KAOPUNnawit/knowsis.
