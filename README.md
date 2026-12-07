# TinyHands

A tiny, fast computer-use model. Instead of looking at screenshots, it reads the screen as a short numbered text list and answers with one small action at a time.

**v0 is the test bench:** practice web pages with tasks, a reader that turns a page into text, a scorer, and a player backed by an existing small model. No training yet.

The plan, status and decisions live in [`product-brain/`](product-brain/).

## Run

```bash
uv sync
uv run playwright install chromium
uv run pytest
```
