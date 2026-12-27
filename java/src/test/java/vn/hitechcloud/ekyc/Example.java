// Example (not a test): credentials come from HITECHCLOUD_EKYC_KEY / HITECHCLOUD_EKYC_SECRET.
package vn.hitechcloud.ekyc;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        EkycClient client = EkycClient.fromEnvironment();
        try {
            System.out.println(client.usage().getUsage());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
