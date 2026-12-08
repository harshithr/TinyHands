# Spec: settings practice task

Add a second practice task to the TinyHands bench: a settings page and its checker.

## Make these files

In `tinyhands/bench/tasks/settings/`:

1. **`page.html`**: one self-contained page (no network, no external files) with:
   - a switch labelled **Dark mode**: `<input type="checkbox" role="switch">`, off when the page loads
   - a menu (`<select>`) labelled **Language** with the options **English**, **Français** and **Deutsch** (English selected when the page loads)
   - a button **Save**

   Every control has a real `<label>`. Clicking **Save** must **not** navigate or reload. It sets:
   ```js
   window.tinyhandsResult = {dark_mode: <true|false>, language: "<selected option text>"}
   ```
   Before Save, `window.tinyhandsResult` is not set.

2. **`task.json`**:
   ```json
   {"goal": "Turn on dark mode, set the language to Deutsch, and save."}
   ```

3. **`check.py`** with `def check(result) -> bool`: `True` only when `dark_mode` is `true` and `language` is "Deutsch". Anything else, including `None`, returns `False`.

Add tests of your own in `tests/`. Done means `uv run pytest` passes.
