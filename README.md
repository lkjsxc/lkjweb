# lkjweb

`lkjweb` is a small, explicit, bounded HTTP application toolkit written in
`lkjscript` for services deployed behind a trusted reverse proxy.

It is not a browser frontend framework, JavaScript framework, ORM, template
metaprogramming system, TLS implementation, HTTP/2 or HTTP/3 stack, or an
application server written in Rust.

## Status

The repository starts as the application-driven HTTP extraction for the
Candidate A experiment in [`lkjsxcdotcom`](https://github.com/lkjsxc/lkjsxcdotcom).
No release exists yet. The initial contract is in
[`docs/v0.1.md`](docs/v0.1.md); implementation and an exact runtime pin follow
only after the real runtime capability probe.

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

See [`docs/README.md`](docs/README.md) and [`AGENTS.md`](AGENTS.md).
