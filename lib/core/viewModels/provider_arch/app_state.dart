import 'package:flutter/foundation.dart';

class BaseModel extends ChangeNotifier {
  bool _isBusy = false;
  bool get isBusy => _isBusy;
  setBusy(bool isBusy) {
    _isBusy = isBusy;
    notifyListeners();
  }
}
