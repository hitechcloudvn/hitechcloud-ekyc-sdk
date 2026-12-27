# HiTechCloud eKYC API — .NET SDK

NuGet package: `HiTechCloud.Ekyc` (.NET 8).

```csharp
using HiTechCloud.Ekyc;

var client = new EkycClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_EKYC_KEY"), ApiSecret = Environment.GetEnvironmentVariable("HITECHCLOUD_EKYC_SECRET") });
```

Build and test: `dotnet test tests/HiTechCloud.Ekyc.Tests`. See the repository [README](../README.md) for the full guide.
