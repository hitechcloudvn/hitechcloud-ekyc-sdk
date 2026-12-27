// Example: credentials come from HITECHCLOUD_EKYC_KEY / HITECHCLOUD_EKYC_SECRET.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-ekyc-kotlin:0.2.0.
package vn.hitechcloud.kotlin.ekyc.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.ekyc.ApiException
import vn.hitechcloud.kotlin.ekyc.Ekyc

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Ekyc()
        try {
            val result = client.usage.getUsage()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
