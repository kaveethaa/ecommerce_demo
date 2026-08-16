import 'package:flutter/foundation.dart';
import '../data/mock_data.dart';

class LocationProvider extends ChangeNotifier {
  ServiceArea? _selected;
  String? _lastError;

  ServiceArea? get selected => _selected;
  String? get lastError => _lastError;
  bool get isServiceable => _selected != null;

  /// Returns true if the zip is serviceable and sets it as current location.
  bool setZip(String zip) {
    final match = MockData.findByZip(zip);
    if (match == null) {
      _lastError = 'Sorry, we don\'t deliver to $zip yet.';
      notifyListeners();
      return false;
    }
    _selected = match;
    _lastError = null;
    notifyListeners();
    return true;
  }

  void clear() {
    _selected = null;
    notifyListeners();
  }
}
