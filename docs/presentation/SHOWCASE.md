<p align="center"><img src="images/banner-en.png" alt="HiTechCloud eKYC API SDK"></p>

# HiTechCloud eKYC API SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Read ID documents and compare faces in your own onboarding flow, from 11 languages.

Download: [PowerPoint](hitechcloud-ekyc-sdk-en.pptx) · [PDF](hitechcloud-ekyc-sdk-en.pdf)

## Document checks inside your own flow

| Before | With this project |
| --- | --- |
| Staff retype names and ID numbers from photos | The API returns the fields it read from the document |
| ID photos stay in mailboxes and shared folders | A session is deleted automatically after 24 hours by default |
| Each language in the company needs its own client code | One manifest generates 11 clients with the same groups and behaviour |
| Timeouts and rate limits are handled differently in every script | 30 s timeout, up to 3 retries and typed errors in every language |

## One session per person

<img src="images/features-en.png" alt="Upload images; Read the document; Compare faces; Delete on request; One API in 11 languages; Requests are signed for you">

## One check from start to deletion

<img src="images/flow-en.png" alt="Create a session → Upload photos → Verify and poll → Delete">

## What the repository contains

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 6 endpoints |
| Endpoint groups: 2 | sessions, usage |
| hitechcloud-ekyc-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## First call in a few minutes

1. Create an API key at ekyc.hitechcloud.vn
2. Install the package for your language, see the Install table
3. Set the environment variables shown below
4. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/ekyc-sdk
cargo add hitechcloud-ekyc

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-ekyc-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1

export HITECHCLOUD_EKYC_KEY=...
export HITECHCLOUD_EKYC_SECRET=...
```

## Before you go live

- **Not an electronic authentication service.** It reads and compares only; it is not a service under Decree 69/2024/ND-CP
- **Consent is your duty.** Collect it before you upload; default plan is 30 requests a minute, 100 checks a month
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-ekyc-sdk-en.pdf)
