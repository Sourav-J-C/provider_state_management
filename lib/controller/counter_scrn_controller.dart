import 'package:flutter/material.dart';

class CounterScrnController with ChangeNotifier {
  int count = 100; //state variable
  void incrementCounter() {
    count++;
    print(count);
    notifyListeners();
  }
}
