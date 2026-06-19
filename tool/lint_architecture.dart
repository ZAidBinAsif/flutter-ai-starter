import 'dart:io';

void main() {
  final repositoryFiles = Directory('lib/features')
      .listSync(recursive: true)
      .whereType<File>()
      .where((file) => file.path.endsWith('_repository.dart'))
      .toList();

  final violations = <String>[];

  for (final file in repositoryFiles) {
    final source = file.readAsStringSync();
    if (!source.contains('Future<Result<')) {
      violations.add(
        '${file.path}: repositories must return Future<Result<T, Failure>>.',
      );
    }
  }

  if (violations.isNotEmpty) {
    stderr.writeln(violations.join('\n'));
    exit(1);
  }

  stdout.writeln('Architecture lint passed.');
}
