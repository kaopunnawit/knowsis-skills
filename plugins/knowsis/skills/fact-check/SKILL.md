---
name: fact-check
description: "Checks study material against its sources with a blind second reader before anyone shares it: lists each claim with the slide, page or timestamp it cites, gives a fresh checker only that claim and that source, and returns flags with a severity and a suggested fix. Works for notes, handouts, slides, flashcards, quizzes and answer keys in any subject. Use when someone asks to fact-check, verify, proofread for accuracy or review study material before publishing."
---

# Blind fact-check (Knowsis)

A model reviewing its own writing tends to repeat its own mistakes. So the check is done by a reader that never sees the writer's reasoning, and a person decides every flag.

## 1. List the claims

Go through the material line by line. Each statement of fact becomes one claim with an id (`c1`, `c2`, …), its exact wording, and what it cites: a slide, a page, a timestamp, or nothing.

- A claim that cites nothing is **outside knowledge**. It is checked against settled textbook fact, never against the material's sources.
- A quiz item's answer is a claim too. So is each answer in an answer key.
- A number with a dosing unit (mg, mcg, µg, ug, ng, g, mL, mEq, mmol, IU, units) in an outside-knowledge line is flagged high at once: outside knowledge never carries a drug dose.

## 2. Check each claim blind

For each group of claims that cite the same pages, start a fresh subagent. If a model from another family is available (Gemini when Claude wrote the material, or the reverse), use it. Give it only the claims and the cited pages, as text and as page images when the pages have pictures. Never give it your own reasoning, drafts or the rest of the material.

Give the checker these rules, as written:

> For each claim, judged only against its own cited evidence:
> - supported: the evidence states it.
> - contradicted: the evidence states something different.
> - unsupported: the evidence does not state it, even if it may be true.
> - uncertain: the evidence is unreadable or ambiguous.
>
> Give a rationale of one or two sentences. When the evidence holds the words that settle it, quote them briefly (else null). For a contradicted or unsupported claim, give a corrected wording that the evidence supports (else null).

Outside-knowledge claims go to a separate checker with these rules:

> Decide whether each line states settled textbook fact that any standard source states the same way:
> - supported: settled and correct; a mnemonic is supported when its expansion is correct.
> - contradicted: wrong.
> - uncertain: contested, too specific to check, a single-study claim, or it gives a drug dose.
>
> Give a rationale of one or two sentences, quote null, and for a contradicted line a corrected wording (else null).

If the checker answers a claim twice, keep the more severe verdict. If it skips a claim, that claim is uncertain.

## 3. Report flags for a person

Every verdict other than supported becomes a flag:

| Verdict | Severity |
| --- | --- |
| contradicted | high |
| unsupported | medium |
| uncertain | medium |
| a dose in outside knowledge | high |

List each flag with the claim's id, its wording, what it cites, the checker's rationale and quote, and the suggested fix. Show the counts: claims checked, and verdicts by kind.

**Publish, print or push nothing until a person has decided every high-severity flag.** Apply a fix only when the person approves it, and change an exam answer's letter only together with its reason. If the person moves an answer away from an official answer key, say on the page what the key says.

Never invent a fact, an exam item, an answer key, a citation or a source to settle a flag. If the sources cannot settle it, the flag stays uncertain.
