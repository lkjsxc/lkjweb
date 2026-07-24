# Current State

Last evidence update: 2026-07-25.

## Current

- `lkjweb` is a new public Apache-2.0 repository with no implementation yet.
- The intended minimum runtime evidence is `lkjscript` main
  `3a28e2e3fc2b22a18ee4cff6ebeec5f68c808c1d`.
- Candidate A in `lkjsxcdotcom` is the real consumer. It is an experiment, not
  an architecture selection.

## Accepted Target

V0.1 is a bounded HTTP/1.x toolkit for trusted reverse proxies: buffered
requests, internal HTTP/1.1, `Connection: close`, and one request per upstream
connection. It parses lossless bytes, serializes bounded responses, and has an
explicit sequential worker lifecycle.

Application policy stays outside this repository. No compatibility promise is
made before 1.0; consumers pin exact commits.

## Deferred

TLS, HTTP/2, HTTP/3, WebSocket, SSE, multipart, uploads, streaming, chunked
requests and responses, keep-alive, async tasks, evented concurrency, ORM,
templates, sessions, authentication, CSRF, static files, proxying, compression,
and middleware ecosystems are deferred.
