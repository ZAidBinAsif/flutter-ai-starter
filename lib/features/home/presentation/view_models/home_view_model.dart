import 'package:flutter/foundation.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/errors/result.dart';
import '../../data/repositories/home_repository.dart';

class HomeViewModel extends ChangeNotifier {
  HomeViewModel(this._repository);

  final HomeRepository _repository;

  bool _disposed = false;
  bool _isLoading = false;
  List<String> _checks = const [];
  Failure? _failure;

  bool get isLoading => _isLoading;
  List<String> get checks => _checks;
  Failure? get failure => _failure;
  bool get hasLoaded => _checks.isNotEmpty;

  Future<void> load() async {
    _isLoading = true;
    _failure = null;
    notifyListeners();

    final result = await _repository.loadArchitectureChecks();
    if (_disposed) {
      return;
    }

    switch (result) {
      case Success<List<String>, Failure>(:final value):
        _checks = value;
      case Err<List<String>, Failure>(:final failure):
        _failure = failure;
        _checks = const [];
    }

    _isLoading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
