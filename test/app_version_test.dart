import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:micro_cow_app/main.dart';

void main() {
  test('appVersion matches the version declared in pubspec.yaml', () {
    final String pubspec = File('pubspec.yaml').readAsStringSync();
    final RegExp versionPattern = RegExp(r'^version:\s*(\S+)', multiLine: true);
    final Match? match = versionPattern.firstMatch(pubspec);

    expect(match, isNotNull);
    expect(appVersion, match!.group(1));
  });

  test('storage keys use a consistent prefix', () {
    expect(storedChainID, startsWith('linera'));
    expect(storedRootChainID, startsWith('linera'));
    expect(storedApplicationID, startsWith('linera'));
    expect(storedGraphQLServiceAddress, startsWith('linera'));
  });
}
