import 'package:khadem/khadem.dart';
import 'package:khadem_app/bootstrap/kernel.dart';
import 'package:test/test.dart';

void main() {
  group('Application Bootstrap', () {
    test('Kernel.bootstrap initializes Khadem services cleanly', () async {
      // Force in-memory SQLite so CI and clean checkouts without a .env file
      // do not attempt a live MySQL TCP connection.
      Khadem.env.set('DB_CONNECTION', 'sqlite');
      Khadem.env.set('DB_DATABASE', ':memory:');

      await Kernel.bootstrap();

      expect(Khadem.isBooted, isTrue);
    });
  });
}
