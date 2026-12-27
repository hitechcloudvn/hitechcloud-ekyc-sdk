// Example: credentials come from HITECHCLOUD_EKYC_KEY / HITECHCLOUD_EKYC_SECRET.
import { Ekyc, ApiError } from "../src";

export async function main(): Promise<void> {
  const client = new Ekyc();
  const result = await client.usage.getUsage();
  console.log(JSON.stringify(result, null, 2));
}

if (require.main === module) {
  main().catch((error: unknown) => {
    if (error instanceof ApiError) console.error(`HTTP ${error.status} ${error.code ?? ""}: ${error.message}`);
    else console.error(error);
    process.exitCode = 1;
  });
}
