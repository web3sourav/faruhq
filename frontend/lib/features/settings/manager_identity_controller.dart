import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../core/services/preferences_service.dart';

class ManagerIdentityController extends ChangeNotifier {
  ManagerIdentityController(this._preferencesService);

  static const defaultManagerName = 'Faru';

  final PreferencesService _preferencesService;

  String _managerName = defaultManagerName;
  bool _managerNameWasEdited = false;
  bool _isDisposed = false;

  String get managerName => _managerName;

  Future<void> loadManagerName() async {
    final savedManagerName = await _preferencesService.loadManagerName();
    if (_isDisposed || _managerNameWasEdited || savedManagerName == null) {
      return;
    }

    _managerName = savedManagerName;
    notifyListeners();
  }

  void updateManagerName(String name) {
    _managerName = name;
    _managerNameWasEdited = true;
    notifyListeners();
    unawaited(_preferencesService.saveManagerName(name));
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
