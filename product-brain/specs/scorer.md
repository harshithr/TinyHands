# Spec: scorer

Build `tinyhands/bench/score.py`: it runs a player on every practice task and reports how it did.

## A player

Any function `player(goal: str, page_text: str, history: list[str]) -> str`. It gets the task's goal, the page as text from `read_page`, and the actions it already sent for this task. It returns one action as a JSON string: an action `do()` understands, or `{"action": "done"}` when it thinks the task is finished.

## `run_bench(player, tasks_dir=None, max_steps=10, report_path="report.json") -> dict`

- `tasks_dir` defaults to `tinyhands/bench/tasks`. Every folder in it with `page.html`, `task.json` and `check.py` is one task. Run them in name order.
- For each task: open `page.html` in headless Chromium (Playwright), then repeat up to `max_steps` times: `read_page` → ask the player → stop if it says `done` → otherwise `do()` it. If the player's answer is invalid or `do()` raises, record the error and end that task as a failure. Never crash the whole run.
- Then read `window.tinyhandsResult` from the page (missing means `None`) and pass it to that task's `check`.
- Time **only the player calls**.

Return, and write as JSON to `report_path`:
```json
{
  "success_rate": 0.5,
  "ms_per_step": 12.3,
  "tasks": [
    {"name": "settings", "success": true, "steps": 4, "actions": ["{...}", "..."], "error": null}
  ]
}
```
`success_rate` is from 0 to 1. `ms_per_step` is the average player time per call over the whole run (0 if there were no calls). `actions` lists every string the player returned, in order.

Add tests of your own in `tests/`. Done means `uv run pytest` passes.
