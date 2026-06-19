import 'dart:io';

const double _minimumLineCoverage = 80;

void main() {
  final file = File('coverage/lcov.info');
  if (!file.existsSync()) {
    stderr.writeln(
      'Missing coverage/lcov.info. Run flutter test --coverage first.',
    );
    exit(1);
  }

  var foundLines = 0;
  var hitLines = 0;

  for (final line in file.readAsLinesSync()) {
    if (line.startsWith('SF:') && _isGenerated(line)) {
      continue;
    }

    if (line.startsWith('LF:')) {
      foundLines += int.parse(line.substring(3));
    }

    if (line.startsWith('LH:')) {
      hitLines += int.parse(line.substring(3));
    }
  }

  if (foundLines == 0) {
    stderr.writeln('Coverage file did not include measurable lines.');
    exit(1);
  }

  final coverage = hitLines / foundLines * 100;
  stdout.writeln('Line coverage: ${coverage.toStringAsFixed(1)}%');

  if (coverage < _minimumLineCoverage) {
    stderr.writeln(
      'Coverage ${coverage.toStringAsFixed(1)}% is below '
      '${_minimumLineCoverage.toStringAsFixed(1)}%.',
    );
    exit(1);
  }
}

bool _isGenerated(String sourceFileLine) {
  return sourceFileLine.endsWith('.freezed.dart') ||
      sourceFileLine.endsWith('.g.dart') ||
      sourceFileLine.contains('/l10n/app_localizations');
}
