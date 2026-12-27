# HiTechCloud eKYC API — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-ekyc:0.2.1` (Java 17+).

```java
EkycClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_EKYC_KEY"))
    .apiSecret(System.getenv("HITECHCLOUD_EKYC_SECRET"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.
