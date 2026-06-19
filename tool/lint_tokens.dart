import 'dart:io';

final RegExp _rawHexColor = RegExp(r'0xFF[0-9A-Fa-f]{6}|Color\(#');

void main() {
  final presentationDirectory = Directory('lib/features');
  if (!presentationDirectory.existsSync()) {
    return;
  }

  final files = presentationDirectory
      .listSync(recursive: true)
      .whereType<File>()
      .where((file) => file.path.contains('/presentation/'))
      .where((file) => file.path.endsWith('.dart'));

  final violations = <String>[];

  for (final file in files) {
    final source = file.readAsStringSync();
    if (_rawHexColor.hasMatch(source)) {
      violations.add('${file.path}: use design tokens instead of raw colors.');
    }
  }

  if (violations.isNotEmpty) {
    stderr.writeln(violations.join('\n'));
    exit(1);
  }

  stdout.writeln('Token lint passed.');
}
