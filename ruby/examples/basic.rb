# frozen_string_literal: true

# Credentials come from HITECHCLOUD_EKYC_KEY / HITECHCLOUD_EKYC_SECRET.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/ekyc"

client = HiTechCloudEkyc::Client.new
begin
  puts client.usage.get_usage.inspect
rescue HiTechCloudEkyc::Error => e
  warn "#{e.class}: #{e.message}"
end
