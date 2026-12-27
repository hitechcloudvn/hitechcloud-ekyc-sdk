// Example (not a test): credentials come from HITECHCLOUD_EKYC_KEY / HITECHCLOUD_EKYC_SECRET.
using System;
using System.Threading.Tasks;
using HiTechCloud.Ekyc;

namespace HiTechCloud.Ekyc.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new EkycClient();
            try
            {
                Console.WriteLine(await client.Usage.GetUsageAsync());
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}
