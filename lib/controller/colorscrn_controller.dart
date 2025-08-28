import 'package:flutter/material.dart';

class ColorscrnController with ChangeNotifier {
  Color? scBg;
  List<Color> myColors = [
    Colors.red,
    Colors.green,
    Colors.black,
    Colors.yellow,
    Colors.blue,
    Colors.grey
  ];
  void changeColor(int index) {
    scBg = myColors[index];
    notifyListeners();
  }
}
