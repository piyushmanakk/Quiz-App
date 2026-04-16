import 'dart:developer' as dev;

class MigrateService {
  /// Seeding is handled by the backend. This remains as a no-op so older
  /// callers do not break if they still reference it.
  static Future<void> uploadAllData() async {
    dev.log('Skipping in-app migration. Use the backend to seed MongoDB.');
  }
}
