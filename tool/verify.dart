import 'dart:io';

Future<void> main() async {
  final integrationDevice = _hostDesktopDevice();
  final commands = <_Command>[
    const _Command('dart', [
      'format',
      '--set-exit-if-changed',
      'lib',
      'test',
      'integration_test',
      'tool',
    ]),
    const _Command('flutter', ['analyze', '--fatal-infos']),
    const _Command('dart', ['run', 'build_runner', 'build']),
    if (Directory('.git').existsSync())
      const _Command('git', ['diff', '--exit-code']),
    const _Command('flutter', ['test', '--coverage']),
    const _Command('dart', ['run', 'tool/check_coverage.dart']),
    if (integrationDevice != null)
      _Command('flutter', [
        'test',
        '-d',
        integrationDevice,
        'integration_test/app_test.dart',
      ]),
    if (File('tool/lint_agent_docs.dart').existsSync())
      const _Command('dart', ['run', 'tool/lint_agent_docs.dart']),
    if (File('tool/run_evals.dart').existsSync())
      const _Command('dart', ['run', 'tool/run_evals.dart']),
  ];

  for (final command in commands) {
    stdout.writeln('\n> ${command.executable} ${command.args.join(' ')}');
    final result = await Process.start(
      command.executable,
      command.args,
      mode: ProcessStartMode.inheritStdio,
    );
    final exitCode = await result.exitCode;
    if (exitCode != 0) {
      stderr.writeln('Command failed with exit code $exitCode.');
      exit(exitCode);
    }
  }

  stdout.writeln('\nVerification passed.');
}

String? _hostDesktopDevice() {
  if (Platform.isMacOS) {
    return 'macos';
  }
  if (Platform.isLinux) {
    return 'linux';
  }
  if (Platform.isWindows) {
    return 'windows';
  }
  return null;
}

class _Command {
  const _Command(this.executable, this.args);

  final String executable;
  final List<String> args;
}
