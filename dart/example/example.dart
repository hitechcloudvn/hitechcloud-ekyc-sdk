// Example: credentials come from HITECHCLOUD_EKYC_KEY / HITECHCLOUD_EKYC_SECRET.
// Run: dart run example/example.dart
import 'package:hitechcloud_ekyc/hitechcloud_ekyc.dart';

Future<void> main() async {
  final client = Ekyc();
  try {
    final result = await client.usage.getUsage();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
