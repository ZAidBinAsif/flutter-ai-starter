import 'package:flutter/foundation.dart';

import '../../data/repositories/{{name.snakeCase()}}_repository.dart';

class {{name.pascalCase()}}ViewModel extends ChangeNotifier {
  {{name.pascalCase()}}ViewModel(this._repository);

  final {{name.pascalCase()}}Repository _repository;

  bool _disposed = false;
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();

    await _repository.load();
    if (_disposed) {
      return;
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
