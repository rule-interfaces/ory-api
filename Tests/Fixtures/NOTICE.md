# Notice

`openapi.json` in this folder is Ory's description of the APIs of Ory Network, copied from
https://github.com/ory/sdk, where it is the file `spec/client/<version>.json` whose version
`spec/client/latest` names. The weekly update (`.github/workflows/update.yml`) copies it again; the history of this
folder says when it changed. It is licensed under the Apache License 2.0, the text of which is in `LICENSE`, unchanged
from that repository; the update stops when the licence there differs. That repository has no `NOTICE` file.

The file is not changed: it is byte-identical to Ory's.

Ory's clients are generated from this file (`scripts/generate.sh` of that repository).
`clients/client/go/api/openapi.yaml` is one of the outputs, so the source is taken and not the output.

## Corrections

The generator reads the description with the corrections of `profile.json`. Each follows Ory's own server code or the
description's own words:

| Correction | Source |
|---|---|
| `GET /.well-known/ory/webauthn.js` answers with `text/javascript`, not JSON | `x/webauthnx/handler.go` of ory/kratos |
| the members and tokens of a project stand below `{project_id}`, as every other call of a project does; with two names for one place, `projects("id")` was ambiguous | the description itself |
| the lists of identities, sessions, courier messages and identity schemas give the header `Link` | `identity/handler.go`, `session/handler.go`, `courier/handler.go`, `schema/handler.go` of ory/kratos |
| the redirects of `/oauth2/auth` and `/oauth2/sessions/logout` are replies beside the 200, so their `Location` is read | the description's own response components |

The servers were read at these commits: ory/kratos `b86338da04a040247a07f46100a86dcfb3875909`, ory/hydra
`4174065ffb052799890f7480f5360a877a67ffc1`, ory/keto `f50b4892b31d01d736720c7ec358db9a1bd3e724` and ory/talos
`8d8d26f12542b042c18daba6345170014c539b08`, all under the Apache License 2.0.

## Names

The rest of `profile.json` is no correction: it names calls, the steps of addresses that end in an identifier and the
lists, and `spelling` reads the word after a colon, as in `/issuedApiKeys/{key_id}:revoke`, as a call of its own.

`x-place` puts `/.well-known/ory/webauthn.js` at `wellKnown.webauthnJs` in the chain of calls; its address is as Ory
states it. Without that, the path word `ory` gives a type that hides the namespace `Ory`.
