# Codex Installation Notes

When a user asks you to install this repository for Codex, run:

```bash
./scripts/install-all.sh
```

If the user wants to update or overwrite an existing installation, run:

```bash
./scripts/install-all.sh --force
```

This repository is intentionally not just `skills/`. Some skills link to `../../tools/...`, so install both:

- Copy `skills/*` to `${CODEX_HOME:-$HOME/.codex}/skills/`.
- Copy `tools/*` to `${CODEX_HOME:-$HOME/.codex}/tools/`.

After installation, tell the user to restart Codex so the skills are discovered.

The first skill to use is usually `$product-marketing`; it creates shared product, audience, positioning, and voice context that the other marketing skills read before asking extra questions.
