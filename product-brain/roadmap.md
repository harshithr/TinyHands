# Roadmap

v0 is the test bench. Features in build order; status and proof are in `status.json`.

1. **signup-task**: practice page with a sign-up form, and its checker.
2. **settings-task**: practice page with settings (a dark mode switch and a language menu), and its checker.
3. **reader**: turns a web page into a numbered text list, and carries out one action on it.
4. **scorer**: runs a player on every practice task and reports success %, milliseconds per step, and each action.
5. **model-player**: an existing small local model (BotPsy-0.8B through llama.cpp) plays the bench.
6. **reader-hardening**: the reader handles the awkward cases real pages have.

After v0: more practice tasks, muscle memory, desktop apps, then training a model of our own on the bench.
