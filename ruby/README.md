# hitechcloud-ekyc (Ruby)

Official Ruby SDK for HiTechCloud eKYC API. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-ekyc", git: "https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/ekyc"

client = HiTechCloudEkyc::Client.new # reads HITECHCLOUD_EKYC_URL, HITECHCLOUD_EKYC_KEY, HITECHCLOUD_EKYC_SECRET
```

Errors inherit from `HiTechCloudEkyc::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
