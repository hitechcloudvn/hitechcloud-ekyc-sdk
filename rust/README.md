# hitechcloud-ekyc (Rust)

Official Rust SDK for HiTechCloud eKYC API. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-ekyc = { git = "https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_ekyc::{Client, Options};

# async fn run() -> Result<(), hitechcloud_ekyc::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_EKYC_URL, HITECHCLOUD_EKYC_KEY, HITECHCLOUD_EKYC_SECRET
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
