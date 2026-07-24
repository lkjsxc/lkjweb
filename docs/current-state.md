# Current State

Last evidence update: 2026-07-25.

## Current

- `lkjweb` has a source-level root-GET socket example over pinned
  `lkjscript` `e7dc259bb9f7f38e9b2424d2dfb50ef78b0b9f76`.
- It receives lossless bytes into `Buf`, recognizes a bounded root-GET request,
  uses an explicit router, serializes `Content-Length` plus `Connection: close`,
  bulk-writes the response with partial-write completion, and closes handles.
- Candidate A in `lkjsxcdotcom` remains the intended consumer and an
  experiment, not an architecture selection.

## Accepted Target

V0.1 is a bounded HTTP/1.x toolkit for trusted reverse proxies: buffered
requests, internal HTTP/1.1, `Connection: close`, and one request per upstream
connection. It will parse lossless bytes, serialize bounded responses, and have
an explicit sequential worker lifecycle.

Application policy stays outside this repository. No compatibility promise is
made before 1.0; consumers pin exact commits.

## Experiment limitation

The current socket example proves source assembly and the byte/socket response
path only. It is not yet the V0.1 parser: general request-line/header parsing,
limits, forms, cookies, route tables, and malformed-request fixtures remain
unimplemented.

## Deferred

TLS, HTTP/2, HTTP/3, WebSocket, SSE, multipart, uploads, streaming, chunked
requests and responses, keep-alive, async tasks, evented concurrency, ORM,
templates, sessions, authentication, CSRF, static files, proxying, compression,
and middleware ecosystems are deferred.
