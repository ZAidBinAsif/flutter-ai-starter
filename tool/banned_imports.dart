import 'dart:io';

const Map<String, String> _bannedPatterns = {
  'flutter_riverpod': 'Riverpod is not part of the default stack.',
  'hooks_riverpod': 'Riverpod is not part of the default stack.',
  'riverpod_annotation': 'Riverpod is not part of the default stack.',
  'package:get_it': 'Use provider, not GetIt.',
  'package:get': 'Use provider, not GetX.',
  'package:flutter_bloc': 'Bloc requires user approval and an ADR.',
  'package:bloc': 'Bloc requires user approval and an ADR.',
  'print(': 'Use AppLogger instead of print().',
};

void main() {
  final dartFiles = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .where((file) => file.path.endsWith('.dart'))
      .where((file) => !file.path.endsWith('.freezed.dart'))
      .where((file) => !file.path.endsWith('.g.dart'));

  final violations = <String>[];

  for (final file in dartFiles) {
    final source = file.readAsStringSync();
    for (final entry in _bannedPatterns.entries) {
      if (source.contains(entry.key)) {
        violations.add('${file.path}: ${entry.value}');
      }
    }
  }

  if (violations.isNotEmpty) {
    stderr.writeln(violations.join('\n'));
    exit(1);
  }

  stdout.writeln('Banned import lint passed.');
}
