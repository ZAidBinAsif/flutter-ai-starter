import 'package:flutter/foundation.dart';

class SettingsViewModel extends ChangeNotifier {
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    _isLoading = false;
    notifyListeners();
  }
}
