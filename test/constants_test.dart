import 'package:flutter_test/flutter_test.dart';
import 'package:micro_cow_app/main.dart';

void main() {
  group('game constants', () {
    test('feeding expiry matches one day in seconds', () {
      expect(COW_LIFE_TIME_WITHOUT_FEED, SECONDS_IN_24_HOURS * 1000000);
    });

    test('connection timeout is one minute', () {
      expect(graphQLConnectionTimeout, const Duration(seconds: 60));
    });
  });
}
