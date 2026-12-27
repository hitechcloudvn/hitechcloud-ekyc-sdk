> **English** | [Tiếng Việt](README.vi.md)

# HiTechCloud eKYC API SDK

[![CI](https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Document reading (ID card / passport) and face matching for your own onboarding flows. It is a reading and matching tool, not an electronic authentication service under Decree 69/2024/ND-CP; you must obtain the data subject's consent.

Official SDKs for **HiTechCloud eKYC API** in 8 languages: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust. 6 endpoints in 2 groups, all generated from one manifest so every language behaves the same.

| | |
|---|---|
| API base URL | `https://ekyc-api.hitechcloud.vn/v1` |
| Authentication | HMAC-SHA256 request signature (`X-HiTechCloud-Key-Id`, `X-HiTechCloud-Timestamp`, `X-HiTechCloud-Nonce`, `X-HiTechCloud-Signature`) |
| Portal (keys, settings) | <https://ekyc.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/tai-lieu/ekyc-dinh-danh-dien-tu> |
| Products | [/ekyc-dinh-danh-dien-tu](https://hitechcloud.vn/ekyc-dinh-danh-dien-tu) |
| Laravel package | [hitechcloudvn/hitechcloud-ekyc-laravel](https://github.com/hitechcloudvn/hitechcloud-ekyc-laravel) |

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_EKYC_URL` | Base URL (default `https://ekyc-api.hitechcloud.vn/v1`) |
| `HITECHCLOUD_EKYC_KEY` | API key (hcek_<20 hex> (key id) + secret (URL-safe base64 string, shown once)) |
| `HITECHCLOUD_EKYC_SECRET` | API secret used to sign requests (never sent over the wire) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

**Request signing.** Each attempt sends a fresh timestamp and a random 32-character hex nonce; the signature is lower-case hex HMAC-SHA256, keyed with your secret, of `METHOD\nTARGET\nTIMESTAMP\nNONCE\nBODY_SHA256`, where TARGET is the request path including `/v1` plus `?query` when present and BODY_SHA256 is the hex SHA-256 of the exact body bytes. The server allows ±5 minutes of clock skew and rejects reused nonces.

> Each key has a mandatory IP allow-list (1–20 CIDR, no wider than /16 IPv4 or /32 IPv6), checked after the signature (403 ip_not_allowed). Failed signature/key/nonce all return 401 {"error":"unauthorized"}; stale timestamp 401 stale_timestamp; reused nonce 401 replayed_request. More than 20 failed attempts per minute from one IP → 429 too_many_failures. A terminated service may still GET/DELETE during its read window.

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk/releases); registry publishing (npm, PyPI, Packagist, Maven Central, NuGet, RubyGems, crates.io) is prepared and switched on once the registry tokens are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk/releases/download/v0.1.0/hitechcloud-ekyc-0.1.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-ekyc @ git+https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk@v0.1.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-ekyc-sdk/go@v0.1.0` |
| PHP 8.1+ | add `{"type": "vcs", "url": "https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk"}` to `repositories`, then `composer require hitechcloud/ekyc-sdk:^0.1` |
| Java 17+ | download `hitechcloud-ekyc-0.1.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-ekyc:0.1.0` once published) |
| C# / .NET 8 | download `HiTechCloud.Ekyc.0.1.0.nupkg` from the release (`dotnet add package HiTechCloud.Ekyc` once published) |
| Ruby 3.1+ | `gem "hitechcloud-ekyc", git: "https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk", tag: "v0.1.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `hitechcloud-ekyc = { git = "https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk", tag = "v0.1.0" }` |

## Quick start

**TypeScript**

```ts
import { Ekyc } from "hitechcloud-ekyc";

const client = new Ekyc({ apiKey: process.env.HITECHCLOUD_EKYC_KEY, apiSecret: process.env.HITECHCLOUD_EKYC_SECRET });
const result = await client.usage.getUsage();
```

**Python**

```python
from hitechcloud_ekyc import Ekyc

client = Ekyc()  # reads HITECHCLOUD_EKYC_* from the environment
result = client.usage.get_usage()
```

**Go**

```go
client, err := ekyc.NewClient(ekyc.Options{}) // reads HITECHCLOUD_EKYC_*
result, err := client.Usage.GetUsage(ctx)
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/)) has its own README, an example and tests.

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `sessions` | POST | `/sessions` | Create a verification session (201). |
| `sessions` | PUT | `/sessions/{id}/images/{kind}` | Upload one raw image for the session. kind: front\|back\|selfie (id_card) or passport\|selfie (passport). |
| `sessions` | POST | `/sessions/{id}/verify` | Queue the check (202). Re-calling while queued/verifying/verified returns the current state. |
| `sessions` | GET | `/sessions/{id}` | Session status (open\|queued\|verifying\|verified\|failed) with result when verified; poll until verified or failed. |
| `sessions` | DELETE | `/sessions/{id}` | Erase the session and its images now. |
| `usage` | GET | `/usage` | This month's usage, plan and data retention hours. |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"ok":false,"error":"<code>"}`.
## Limits

Default plan: 30 signed requests/min per service (plan ceiling 120), 100 verifications/month, 3 keys; at most 5 queued verifications per service; live sessions capped at 50 × rate_per_minute. Edge limits per IP: 10 req/s (burst 20), image uploads 4 req/s (burst 8), unsigned requests 30/min, 20 concurrent connections. Data auto-deleted after 24 h by default (configurable 1–720 h in the portal).

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)
