import 'package:khadem/khadem.dart';
import 'package:khadem_app/bootstrap/kernel.dart';
import 'package:test/test.dart';

void main() {
  group('Application Bootstrap', () {
    test('Kernel.bootstrap initializes Khadem services cleanly', () async {
      await Kernel.bootstrap();

      expect(Khadem.isBooted, isTrue);
    });
  });
}
