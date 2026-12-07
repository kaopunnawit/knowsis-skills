# Knowsis Skills

Agent Skills that turn lectures, handouts and past papers into checked study material: medical education first, any subject next. For people who work in Claude Code, VS Code, Gemini CLI, Codex or GitHub. Everyone else can use the same pipelines in [Knowsis Studio](https://knowsis.vercel.app), with no install.

Every skill keeps three rules:

1. Every fact cites its slide, page or timestamp. Nothing is invented: no fact, past-paper item, answer key, hook or citation.
2. An independent second reader checks each claim against only the source it cites, and what it cannot confirm becomes a flag.
3. Nothing is published until a person has decided every high-severity flag.

## Skills

| Skill | You give it | You get |
| --- | --- | --- |
| `handout` | A lecture PDF and past papers | A follow-along handout: one page per topic, cited bullets, tape targets, past-paper items with an upside-down key |
| `peer-tutoring-deck` | Handouts, lab manuals and past papers | A question-first student deck, a tutor deck, and learning and tutor PDFs |
| `lecture-review` | A timestamped transcript | A topic map, a YouTube description and flagged errors |
| `case-presentation` | A clinical case and its sources | An interactive case presentation with a QR code per slide and a tutor view |
| `anki-cards` | Lecture slides | Anki cloze cards |
| `spot-trainer` | A gross-lab checklist and an atlas | A spot trainer |
| `spot-qa` | A spot-test question file | A question and answer PDF |
| `playground` | Your notes | A study game from a template: a 3D labyrinth, a quiz show, flashcards or an escape room |
| `fact-check` | Any study material and its sources | Flags from a blind second reader, with severity and a suggested fix |

## Install

**Claude Code**, as a plugin:

```sh
claude plugin marketplace add KAOPUNnawit/knowsis-skills
claude plugin install knowsis@knowsis-skills
```

Then ask for what you need ("make a handout from this lecture"), or call a skill directly: `/knowsis:handout`, `/knowsis:fact-check`.

**One skill only, or another agent:** copy a folder from `plugins/knowsis/skills/` into your agent's skills folder:

- Claude Code: `~/.claude/skills/`
- Gemini CLI: `~/.gemini/skills/`
- Other agents that read `SKILL.md`: check your tool's documentation for its folder.

Zip a skill's folder to upload it in claude.ai's Skills settings.

Claude Pro and Max plans, and Google AI plans, are meant for the providers' own apps. Running these skills inside Claude Code, claude.ai, Gemini CLI or Antigravity keeps you within those rules.

## Where the skills come from

The pipeline skills are built from the Knowsis repository's `skills/` folder and the source prompts it copies. Each `SKILL.md` ends with the repository and commit its prompt came from. Maintainers refresh them with:

```sh
scripts/sync.sh <path to a Knowsis checkout>
claude plugin validate .
```

`fact-check` lives only here.

## Licence

All rights reserved for now. The owner plans to release Knowsis and these skills under an open-source licence after the Visionaries Pitching 2026 competition. The drama list inside `handout/references/episodes.tsv` is CC BY-SA 4.0, because its summaries come from Wikipedia and Fandom wikis; its sources are in `episodes-LICENSE.md` beside it.
