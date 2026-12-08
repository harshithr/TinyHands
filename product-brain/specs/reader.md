# Spec: reader

Build `tinyhands/reader.py`: it turns a web page into a short numbered text list a tiny model can read, and carries out one action on it.

## `read_page(page) -> tuple[str, dict[int, Locator]]`

`page` is a Playwright sync `Page`. Return the text, and a dict from each number to a Playwright `Locator` for that element.

**Which elements:** only things a person can act on, in page order:

| Element | Role |
|---|---|
| `input` of type text, email, password, search, number, tel, url (or no type) | `textbox` |
| `textarea` | `textbox` |
| `input type=checkbox` | `checkbox`, or `switch` if it has `role="switch"` |
| `input type=radio` | `radio` |
| `select` | `combobox` |
| `button`, `input type=submit` or `type=button` | `button` |
| `a` with an `href` | `link` |

Skip anything hidden: `type=hidden`, the `hidden` attribute, `display: none` or `visibility: hidden` (on it or a parent).

**Name**, first one found: `aria-label` → text of the element(s) named by `aria-labelledby` → text of a `<label for=…>` → text of a `<label>` wrapped around it → `placeholder` → its own text (buttons, links) → `value` (submit or button inputs). Spaces are trimmed and runs of whitespace become one space.

**Each line:** `[n] role "name"`, numbered from 1, then:
- textbox or combobox with a non-empty value: ` = "value"` (for a combobox, the selected option's text)
- checkbox, switch or radio: ` (checked)` or ` (unchecked)`

Lines are joined with `\n`. Example:
```
[1] textbox "Name" = "Ada"
[2] checkbox "I accept the terms" (unchecked)
[3] button "Sign up"
```

## `do(refs, action) -> None`

`refs` is the dict from `read_page`. `action` is a JSON string, one of:
```json
{"action": "click", "ref": 3}
{"action": "fill", "ref": 1, "text": "Ada"}
{"action": "check", "ref": 2}
{"action": "uncheck", "ref": 2}
{"action": "select", "ref": 4, "text": "Deutsch"}
```
Raise `ValueError` for text that isn't JSON, an unknown action, a missing field or a ref that isn't in `refs`. (`{"action": "done"}` is handled by the scorer, not here.)

Add tests of your own in `tests/`. Done means `uv run pytest` passes.
