# Spec: model player

Connect an existing small local model to the bench, so we get TinyHands' first real score.

The model is **BotPsy-0.8B**, served by **llama.cpp's `llama-server`** with its OpenAI-style API. The exam starts the server for you; its address is in the environment variable `TINYHANDS_MODEL_URL` (for example `http://127.0.0.1:8088`).

## Build `tinyhands/model_player.py`

`make_player(base_url: str) -> player`: returns a player (see Job 4) that asks the model for the next action through `POST {base_url}/v1/chat/completions`.

- Tell the model the goal, the page text, its history and the action format.
- **Every answer must be a valid action.** Force it: send a JSON Schema in `response_format` so the server can only produce one of the allowed actions.
- Turn the model's thinking off (`"chat_template_kwargs": {"enable_thinking": false}`) to keep steps fast.
- Use only the Python standard library for HTTP (no new dependencies).

## Add a command

`python -m tinyhands.bench --model-url URL [--report PATH]` runs `run_bench` with the model player and writes the report to PATH (default `report.json`).

Done means `uv run pytest` passes and the command produces a report. The score itself can be low: this job is about a working, honest baseline.
