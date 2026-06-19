class HomeLocalService {
  const HomeLocalService({this.shouldFail = false});

  final bool shouldFail;

  Future<List<String>> fetchArchitectureChecks() async {
    if (shouldFail) {
      throw StateError('Proof feature failed');
    }

    return const [
      'Provider dependency injection',
      'ChangeNotifier ViewModel',
      'Result-based repository',
      'Design-system component',
    ];
  }
}
