import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prosperi/advisory/comparison.dart';
import 'package:prosperi/main.dart';

class _FixtureBundle extends CachingAssetBundle {
  _FixtureBundle(this.body);

  final String body;

  @override
  Future<ByteData> load(String key) async {
    if (key != AdvisoryComparison.assetPath) {
      throw StateError('Unexpected asset: $key');
    }
    return ByteData.sublistView(Uint8List.fromList(utf8.encode(body)));
  }
}

void main() {
  final fixture = File(AdvisoryComparison.assetPath).readAsStringSync();

  test('reads the shared fixture and displays integer ZAR correctly', () {
    final comparison = AdvisoryComparison.decode(fixture);
    expect(comparison.contributionDisplay, 'R1,000.00');
    expect(
      comparison.options.map((option) => option.id),
      orderedEquals(AdvisoryComparison.optionIds),
    );
  });

  test('rejects an unknown version and non-integer contributions', () {
    expect(
      () => AdvisoryComparison.decode(fixture.replaceFirst('1.0.0', '2.0.0')),
      throwsFormatException,
    );
    for (final input in ['-100', '1.25', '9007199254740992']) {
      expect(
        () => AdvisoryComparison.decode(fixture.replaceFirst('100000', input)),
        throwsFormatException,
      );
    }
  });

  test('rejects duplicate options', () {
    expect(
      () => AdvisoryComparison.decode(
        fixture.replaceFirst('ordinary_savings', 'retirement_annuity'),
      ),
      throwsFormatException,
    );
  });

  testWidgets('shows the same comparison and no personalized advice', (
    tester,
  ) async {
    await tester.pumpWidget(
      DefaultAssetBundle(
        bundle: _FixtureBundle(fixture),
        child: const ProsperiApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Compare savings options'), findsOneWidget);
    expect(find.text('Example contribution: R1,000.00'), findsOneWidget);
    expect(find.textContaining('Not financial or tax advice'), findsOneWidget);
    expect(find.text('Retirement annuity'), findsOneWidget);
    expect(find.text('Tax-free investment'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Ordinary savings'), 180);
    expect(find.text('Ordinary savings'), findsOneWidget);
  });

  testWidgets('malformed response fails closed', (tester) async {
    await tester.pumpWidget(
      DefaultAssetBundle(
        bundle: _FixtureBundle('{}'),
        child: const ProsperiApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('The comparison is unavailable right now.'),
      findsOneWidget,
    );
    expect(find.text('Retirement annuity'), findsNothing);
  });
}
