# kora_scoreboard agent guide

`kora_scoreboard` is a Kora scoreboard resource: a `kora_lib` NUI app showing online players, on-duty police and the readiness of police-gated activities, plus optional nearby player ID labels. Layout: `fxmanifest.lua`, `shared/config.lua` (config registered via `Kora.config`), `client/client.lua` (app, key mapping, ID drawing), `server/server.lua` (data callback and busy-state relay), `client/fft_hooks.lua` (optional dev hooks), `.workspace/test/` (offline Lua check) and `.workspace/qa/` (kora_qa feature files).

## Documentation

User-facing documentation lives in `.workspace/docs/` (Markdown, published via the Kora Docusaurus site, kora_docs_next). Read `.workspace/docs/index.md` first; it has the documentation map. Layout: `index.md` (overview and map), `installation.md` (install, manifest, requirements, tests), `how-to-use.md` (panel behaviour, counts, activity status, nearby IDs, FFT hooks), `commands.md` (commands, key mapping, toggle/hold), topic pages `configuration.md`, `events.md` and `troubleshooting.md`. There is no `api/` section because the resource has no exports apart from the optional FFT hooks.

When you add, change, or remove a feature, config option, command, export, event, item, permission, or database table/column, update the matching page in `.workspace/docs/` in the same change. Keep docs accurate to the code; do not document behaviour that does not exist.

Docs live in `.workspace/docs/`, kora_qa scenarios in `.workspace/qa/` (`qa_feature '.workspace/qa/*.feature'`). Release notes: `.workspace/CHANGELOG.md` and `.workspace/patchnotes.md`. The version check is `server/kora_versioncheck.lua`; FFT hooks, where present, are `client/fft_hooks.lua` and `server/fft_hooks_server.lua`.

Docs rules: plain Markdown with `title`/`sidebar_position` front matter (no `id`/`slug`), relative links only between docs pages, assets inside `.workspace/docs/`, fenced code blocks with a language, and no raw `<`, `>`, `{`, `}` outside code (pages are parsed as MDX). The release version comes from `fxmanifest.lua`'s `version` field.

## Shared contribution standards

Read [CONTRIBUTING.md](.github/CONTRIBUTING.md) before editing. Humans and agents follow
the same Kora standards and self-contained local Lua checks. Preserve the domain
constraints above and in module guides; record policy conflicts explicitly.

Copyright © 2026 Kora Framework (new contribution guidance).
