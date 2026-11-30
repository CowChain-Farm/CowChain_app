import 'package:flutter_test/flutter_test.dart';
import 'package:micro_cow_app/core/providers/cow_provider.dart';

void main() {
  group('normalizeGraphQLAddress', () {
    test('adds the default scheme when missing', () {
      expect(normalizeGraphQLAddress('127.0.0.1:8080'), 'http://127.0.0.1:8080');
    });

    test('replaces localhost with the loopback address', () {
      expect(normalizeGraphQLAddress('http://localhost:8080'), 'http://127.0.0.1:8080');
    });

    test('preserves an explicit https scheme', () {
      expect(normalizeGraphQLAddress('https://example.test/graphql'), 'https://example.test/graphql');
    });

    test('trims surrounding whitespace', () {
      expect(normalizeGraphQLAddress('  127.0.0.1:8080  '), 'http://127.0.0.1:8080');
    });
  });
}
