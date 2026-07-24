# Agent Instructions

## Canon

Read `docs/current-state.md`, then the contract owner in `docs/`, before
changing public behavior. Use status terms exactly: **Current**, **Accepted
Target**, **Experiment**, **Deferred**, **Rejected**, and **Superseded**.

## Boundaries

This repository owns generic, bounded reverse-proxy-oriented HTTP behavior. It
must not contain application routes, users, authentication, sessions, CSRF,
SQLite schemas, ORM behavior, article rendering, CSS, migrations, or proxy
configuration.

## Source discipline

- Authored Markdown and `.lkjscript` files are at most 200 lines.
- Respect the `lkjscript` immediate source-directory width limit.
- Parsing begins from lossless bytes; replacement decoding is forbidden.
- Limits and failures are explicit; no unbounded cache or silent fallback.
- Do not add fake interfaces for deferred capabilities.

## Verification

Use the canonical `meta/scripts/verify.sh` once implemented. Every substantive
commit has `Tested:` and `Not-tested:` trailers. Never claim an unrun command.
