import 'dart:io';

import 'package:yaml/yaml.dart';

void main() {
  final scenarioDirectory = Directory('evals/scenarios');
  if (!scenarioDirectory.existsSync()) {
    stderr.writeln('Missing evals/scenarios.');
    exit(1);
  }

  final scenarios =
      scenarioDirectory
          .listSync()
          .whereType<File>()
          .where((file) => file.path.endsWith('.yaml'))
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));

  if (scenarios.isEmpty) {
    stderr.writeln('No eval scenarios found.');
    exit(1);
  }

  for (final scenario in scenarios) {
    _runScenario(scenario);
  }

  stdout.writeln('Agent evals passed.');
}

void _runScenario(File scenarioFile) {
  final yaml = loadYaml(scenarioFile.readAsStringSync()) as YamlMap;
  final name = yaml['name'] as String;
  final fixture = Directory(yaml['fixture'] as String);

  if (!fixture.existsSync()) {
    stderr.writeln('$name: fixture ${fixture.path} is missing.');
    exit(1);
  }

  for (final expected in yaml['expect_files'] as YamlList) {
    final path = '${fixture.path}/$expected';
    if (!File(path).existsSync()) {
      stderr.writeln('$name: expected file missing: $path');
      exit(1);
    }
  }

  final forbiddenImports = (yaml['forbidden_imports'] as YamlList?) ?? const [];
  final source = fixture
      .listSync(recursive: true)
      .whereType<File>()
      .where((file) => file.path.endsWith('.dart') || file.path.endsWith('.md'))
      .map((file) => file.readAsStringSync())
      .join('\n');

  for (final forbidden in forbiddenImports) {
    if (source.contains(forbidden as String)) {
      stderr.writeln('$name: forbidden import or token found: $forbidden');
      exit(1);
    }
  }

  stdout.writeln('$name passed.');
}
