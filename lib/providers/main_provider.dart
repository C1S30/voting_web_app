import 'package:flutter/material.dart';

class MainProvider extends ChangeNotifier {
  bool isRegistering = false;
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  set selectedIndex (int newIndex) {
    _selectedIndex = newIndex;
    notifyListeners();
  }

  void toggleRegistering() {
    isRegistering = !isRegistering;
    notifyListeners();
  }

}
