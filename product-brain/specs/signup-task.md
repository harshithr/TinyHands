# Spec: sign-up practice task

Add the first practice task to the TinyHands bench: a sign-up page and the checker that says whether it was filled in correctly.

## Make these files

In `tinyhands/bench/tasks/signup/`:

1. **`page.html`**: one self-contained page (no network, no external files) with a form:
   - a text field labelled **Name**
   - an email field labelled **Email**
   - a checkbox labelled **I accept the terms**
   - a button **Sign up**

   Every field has a real `<label>`. When the form is submitted, the page must **not** navigate or reload. Instead it sets:
   ```js
   window.tinyhandsResult = {name: "<Name field>", email: "<Email field>", terms: <true|false>}
   ```
   Before submit, `window.tinyhandsResult` is not set.

2. **`task.json`**:
   ```json
   {"goal": "Sign up with the name Ada Lovelace and the email ada@example.com, and accept the terms."}
   ```

3. **`check.py`** with `def check(result) -> bool`. It returns `True` only when `result` is a dict with `name` "Ada Lovelace", `email` "ada@example.com" and `terms` `true` (ignore spaces at either end of the text). Anything else, including `None`, returns `False`.

Add tests of your own in `tests/`. Done means `uv run pytest` passes.
