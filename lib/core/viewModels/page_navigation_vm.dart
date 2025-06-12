import 'package:flutter/foundation.dart';

class PageNavigationViewModel extends ChangeNotifier {
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  set setCurrentIndex(int index) {
    _currentIndex = index;

    notifyListeners();
  }
}
