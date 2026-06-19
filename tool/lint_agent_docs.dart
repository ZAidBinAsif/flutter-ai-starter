import 'dart:io';

Future<void> main() async {
  _checkLineLimit('AGENTS.md', 120);
  _checkLineLimit('.cursor/rules/000-project.mdc', 30);
  _checkLineLimit('.cursorrules', 20);
  _checkNoDuplicateIndex('.cursorrules');
  _checkNoDuplicateIndex('.cursor/rules/000-project.mdc');

  await _run('dart', ['run', 'tool/lint_architecture.dart']);
  await _run('dart', ['run', 'tool/banned_imports.dart']);
  await _run('dart', ['run', 'tool/lint_tokens.dart']);

  stdout.writeln('Agent docs lint passed.');
}

void _checkLineLimit(String path, int maxLines) {
  final file = File(path);
  if (!file.existsSync()) {
    stderr.writeln('$path is missing.');
    exit(1);
  }

  final lineCount = file.readAsLinesSync().length;
  if (lineCount > maxLines) {
    stderr.writeln('$path has $lineCount lines; max is $maxLines.');
    exit(1);
  }
}

void _checkNoDuplicateIndex(String path) {
  final source = File(path).readAsStringSync();
  const duplicateMarkers = [
    '| Skill |',
    '| Rule |',
    'Skills (workflows)',
    'Rules (guardrails)',
  ];

  for (final marker in duplicateMarkers) {
    if (source.contains(marker)) {
      stderr.writeln('$path duplicates the canonical AGENTS.md index.');
      exit(1);
    }
  }
}

Future<void> _run(String executable, List<String> args) async {
  final result = await Process.run(executable, args);
  stdout.write(result.stdout);
  stderr.write(result.stderr);

  if (result.exitCode != 0) {
    exit(result.exitCode);
  }
}
