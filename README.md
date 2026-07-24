# lkjweb

`lkjweb` is a small, explicit, bounded HTTP application toolkit written in
`lkjscript` for services deployed behind a trusted reverse proxy.

It is not a browser frontend framework, JavaScript framework, ORM, template
metaprogramming system, TLS implementation, HTTP/2 or HTTP/3 stack, or an
application server written in Rust.

## Status

The repository is the application-driven HTTP extraction for the Candidate A
experiment in [`lkjsxcdotcom`](https://github.com/lkjsxc/lkjsxcdotcom). It pins
`lkjscript` as a submodule and includes a real one-request root-GET socket
example. No release exists yet; the complete V0.1 contract remains in progress.
See [`docs/current-state.md`](docs/current-state.md) for exact limitations.

## Principles

- Explicit immutable products and bounded work.
- Deterministic byte-first parsing with explicit errors.
- No hidden global state, reflection, route annotations, or code generation.
- Thin host policy; application policy remains with the application.
- Source structured for inspection and retrieval.

## Scope boundary

The toolkit will own HTTP parsing and serialization, routes, queries, forms,
cookies, escaping, and a sequential server worker. It will not own users,
authentication, sessions, CSRF, SQLite schemas, Markdown, templates, migration,
or production proxy configuration.

Run `meta/scripts/verify.sh` after initializing submodules. See
[`docs/README.md`](docs/README.md) and [`AGENTS.md`](AGENTS.md).
