//! Example: credentials come from `HITECHCLOUD_EKYC_KEY` / `HITECHCLOUD_EKYC_SECRET`.
//! Run with `cargo run --example basic`.

use hitechcloud_ekyc::{Client, Options};

#[tokio::main(flavor = "current_thread")]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new(Options::default())?;
    let result = client.usage().get_usage().await?;
    println!("{result}");
    Ok(())
}
