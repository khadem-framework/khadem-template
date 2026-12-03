import 'package:khadem/khadem.dart';
import 'package:khadem_app/bootstrap/kernel.dart';
import 'package:test/test.dart';

void main() {
  group('Application Bootstrap', () {
    test('Kernel.bootstrap initializes Khadem services cleanly', () async {
      // Register core providers first so Khadem.env can force in-memory SQLite
      // before configs/database initialize (safe with or without a .env file).
      Khadem.register(Kernel.allProviders);
      Khadem.env.set('DB_CONNECTION', 'sqlite');
      Khadem.env.set('DB_DATABASE', ':memory:');
      Khadem.loadConfigs(Kernel.configs);
      Khadem.migrator.registerAll(Kernel.migrations);
      Khadem.seeder.registerAll(Kernel.seeders);
      await Khadem.boot();

      expect(Khadem.isBooted, isTrue);
    });
  });
}
