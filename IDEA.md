# TinyHands (working name)

## The idea, in the founder's words (8 Dec 2026)

> "Build a smallest possible computer use and super efficient and super fast, a new kind of computer use model."

Computer use: a model that operates a computer by itself, reading what's on screen and clicking, typing and scrolling.

## Why it exists

The first project for TinyIntel to build (TinyIntel plan, §19.1). TinyIntel is the manager; Claude Code and agy do the coding.

## Status

**Decided 8 Dec 2026:** TinyHands v0 (the test bench) is TinyIntel's first project. Training the model comes later. Nothing is built yet; next is writing the exam tasks with the founder.

## Review by Claude and Gemini Neon (8 Dec 2026)

- **The "new kind":** read the screen as a short text list (browser DOM/accessibility tree) instead of screenshots, and reply with short, strict action commands. A tiny model could win on speed and cost for repetitive web and desktop tasks, but not for visual apps, canvases or games. *(Both, guesses.)*
- **Muscle memory:** save a task that worked as a replay script, and wake the model only when the screen changes. *(Claude only.)*
- **The exam can be fully automatic:** tasks in a local sandbox that resets, each checked by a program (form data received, file in the right place, setting saved).
- **v0, with no training:** a few local practice web pages, a page-to-text reader, an off-the-shelf small model, and a scorer (success %, ms per step, model size).
- **Risks:** two unknowns at once (TinyIntel and the model); messy accessibility trees in real apps; training on a 4 GB GPU will be slow and tight on memory.
- **Disagreement:** Neon says it's a poor *first* project for TinyIntel (prove TinyIntel on something boring first). Claude says it works if v0 is plain software with tests.
