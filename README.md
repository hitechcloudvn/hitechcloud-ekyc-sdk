<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud eKYC API SDK: Read ID documents and compare faces in your own onboarding flow, from 11 languages"></p>

# HiTechCloud eKYC API SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for the HiTechCloud eKYC API: upload photos of a citizen ID card or passport and a face, then read the extracted fields and the match result. For products that check documents during sign-up. You need an API key with a signing secret and the consent of the person in the photos.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-ekyc-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-ekyc-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="One session per person: Upload images; Read the document; Compare faces; Delete on request; One API in 11 languages; Requests are signed for you"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Create a session → Upload photos → Verify and poll → Delete"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://ekyc-api.hitechcloud.vn/v1` |
| Authentication | HMAC-SHA256 request signature (`X-HiTechCloud-Key-Id`, `X-HiTechCloud-Timestamp`, `X-HiTechCloud-Nonce`, `X-HiTechCloud-Signature`) |
| Portal (keys, settings) | <https://ekyc.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/tai-lieu/ekyc-dinh-danh-dien-tu> |
| Products | [/ekyc-dinh-danh-dien-tu](https://hitechcloud.vn/ekyc-dinh-danh-dien-tu) |
| Laravel package | [hitechcloudvn/hitechcloud-ekyc-laravel](https://github.com/hitechcloudvn/hitechcloud-ekyc-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk/releases/download/v0.2.1/hitechcloud-ekyc-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-ekyc @ git+https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-ekyc-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/ekyc-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/ekyc-sdk)) |
| Java 17+ | download `hitechcloud-ekyc-0.2.1.jar` from the release (Maven `vn.hitechcloud:hitechcloud-ekyc:0.2.1` once published) |
| C# / .NET 8 | download `HiTechCloud.Ekyc.0.2.1.nupkg` from the release (`dotnet add package HiTechCloud.Ekyc` once published) |
| Ruby 3.1+ | `gem "hitechcloud-ekyc", git: "https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-ekyc` ([crates.io](https://crates.io/crates/hitechcloud-ekyc)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-ekyc-kotlin:0.2.1")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk.git", from: "0.2.1")`, product `HiTechCloudEkyc` |
| Dart 3.3+ / Flutter | `hitechcloud_ekyc: {git: {url: https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_ekyc` once on pub.dev) |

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

**Kotlin**

```kotlin
val client = Ekyc() // reads HITECHCLOUD_EKYC_*
val result = client.usage.getUsage() // suspend
```

**Swift**

```swift
let client = try Ekyc() // reads HITECHCLOUD_EKYC_*
let result = try await client.usage.getUsage()
```

**Dart / Flutter**

```dart
final client = Ekyc(); // reads HITECHCLOUD_EKYC_*
final result = await client.usage.getUsage();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_EKYC_URL` | Base URL (default `https://ekyc-api.hitechcloud.vn/v1`) |
| `HITECHCLOUD_EKYC_KEY` | API key: key ID `hcek_…`; the secret is shown once |
| `HITECHCLOUD_EKYC_SECRET` | API secret used to sign requests (never sent over the wire) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

**Request signing.** Each attempt sends a fresh timestamp and a random 32-character hex nonce; the signature is lower-case hex HMAC-SHA256, keyed with your secret, of `METHOD\nTARGET\nTIMESTAMP\nNONCE\nBODY_SHA256`, where TARGET is the request path including `/v1` plus `?query` when present and BODY_SHA256 is the hex SHA-256 of the exact body bytes. The server allows ±5 minutes of clock skew and rejects reused nonces.

> Every key has a mandatory IP allow-list: 1 to 20 CIDR ranges, no wider than /16 for IPv4 or /32 for IPv6. It is checked after the signature (`403 ip_not_allowed`). A wrong signature, key or nonce returns `401 unauthorized`, an old timestamp `401 stale_timestamp`, a reused nonce `401 replayed_request`. More than 20 failed attempts a minute from one IP return `429 too_many_failures`. A terminated service can still read and delete sessions during its read window.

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

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
