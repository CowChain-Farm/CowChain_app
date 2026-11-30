import 'package:flutter_test/flutter_test.dart';
import 'package:micro_cow_app/core/network/graphql_service.dart';

void main() {
  group('normalizeGraphQLError', () {
    test('reports an unregistered app before generic node failures', () {
      const String message = '$errNode: $errRegister';

      expect(normalizeGraphQLError(message), 'app not registered');
    });

    test('maps transport failures to user-facing messages', () {
      expect(normalizeGraphQLError('HandshakeException: closed'), 'unable to connect');
      expect(normalizeGraphQLError('Failed host lookup: example'), 'unable to connect');
      expect(normalizeGraphQLError('FormatException: bad uri'), 'invalid address');
      expect(normalizeGraphQLError('TimeoutException after 60s'), 'connection timeout');
    });

    test('keeps unknown messages intact', () {
      expect(normalizeGraphQLError('custom failure'), 'custom failure');
    });
  });
}
