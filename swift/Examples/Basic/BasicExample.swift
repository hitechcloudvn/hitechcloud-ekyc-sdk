// Example: credentials come from HITECHCLOUD_EKYC_KEY / HITECHCLOUD_EKYC_SECRET.
// Run: swift run HiTechCloudEkycExample
import Foundation
import HiTechCloudEkyc

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try Ekyc()
            let result = try await client.usage.getUsage()
            print(result)
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
