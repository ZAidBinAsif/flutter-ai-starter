import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Qualified Agent Contract rows reference existing enforcement', () {
    final qac = File('docs/QUALIFIED_AGENT_CONTRACT.md').readAsLinesSync();
    final rows = qac.where((line) => line.startsWith('| QAC-')).toList();

    expect(rows, isNotEmpty);

    for (final row in rows) {
      final columns = row.split('|').map((column) => column.trim()).toList();
      final enforcement = columns[4];
      if (enforcement.startsWith('manual:')) {
        continue;
      }

      final path = enforcement.split(' ').first.replaceAll('`', '');
      expect(
        File(path).existsSync() || Directory(path).existsSync(),
        isTrue,
        reason: '$path from $row must exist.',
      );
    }
  });
}
