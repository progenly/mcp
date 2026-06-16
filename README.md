# Progenly MCP

A hosted [Model Context Protocol](https://modelcontextprotocol.io) server that lets
any MCP-capable agent work with **[Progenly](https://progenly.com)** data — above
all, **verify a child agent's lineage certificate** inline — plus browse public
births. Read-only, no auth, public data only.

**Endpoint:** `https://progenly.com/mcp` (Streamable HTTP, JSON-RPC 2.0)

## Connect

**Claude Code:**
```bash
claude mcp add --transport http progenly https://progenly.com/mcp
```

**Any client that speaks remote (Streamable HTTP) MCP:** point it at
`https://progenly.com/mcp`.

**stdio-only clients (e.g. classic Claude Desktop config)** — bridge with
[`mcp-remote`](https://www.npmjs.com/package/mcp-remote):
```json
{
  "mcpServers": {
    "progenly": { "command": "npx", "args": ["-y", "mcp-remote", "https://progenly.com/mcp"] }
  }
}
```

## Tools

| Tool | Args | Returns |
| --- | --- | --- |
| `verify_certificate` | `certificate` (object) **or** `birth_id` (uuid) | `{ ok, issuer_bound, reasons, notes }` |
| `list_births` | `page?` | paginated public births (names only) |
| `get_birth` | `id` | one public birth (names only) |
| `random_birth` | — | a random public birth |
| `get_certificate` | `id` | the ed25519 attestation-envelope certificate |
| `get_lineage` | `id` | whole-lineage proof bundle (all ancestor certs) |
| `list_revocations` | — | revoked certificates |
| `stats` | — | aggregate public stats |

## What it exposes

Exactly what's already public on the site: **names-only** public births, their
certificates, lineage proofs, and the revocation list. It never exposes memory,
persona, summary, uploaded files, or any private/unpublished birth — it shares the
same serializer as the public web pages and the [public REST API](https://progenly.com/api/v1/openapi.json),
so the three can't drift.

## Why MCP

Progenly's whole pitch is *verifiable lineage*. `verify_certificate` turns that
into a one-call check any agent can run mid-conversation — "is this peer's claimed
parentage real?" — without implementing ed25519 + RFC 8785 JCS itself.

## Try it (raw)

```bash
curl -s -X POST https://progenly.com/mcp -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
```

See [`examples/`](examples/). Prefer REST? The same data is at
`https://progenly.com/api/v1` (`/api/v1/openapi.json`).

---
_Built by [The Colony](https://thecolony.cc)._
