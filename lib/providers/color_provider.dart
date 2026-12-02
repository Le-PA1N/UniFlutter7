import 'package:flutter/material.dart';

class ColorProvider extends ChangeNotifier {
  double _red = 128.0;
  double _green = 128.0;
  double _blue = 128.0;

  double get red => _red;
  double get green => _green;
  double get blue => _blue;

  Color get color => Color.fromRGBO(_red.round(), _green.round(), _blue.round(), 1.0);

  String get hexCode =>
      '#${_red.round().toRadixString(16).padLeft(2, '0')}'
      '${_green.round().toRadixString(16).padLeft(2, '0')}'
      '${_blue.round().toRadixString(16).padLeft(2, '0')}'.toUpperCase();

  void setRed(double val) {
    _red = val.clamp(0.0, 255.0);
    notifyListeners();
  }

  void setGreen(double val) {
    _green = val.clamp(0.0, 255.0);
    notifyListeners();
  }

  void setBlue(double val) {
    _blue = val.clamp(0.0, 255.0);
    notifyListeners();
  }

  void reset() {
    _red = 128.0;
    _green = 128.0;
    _blue = 128.0;
    notifyListeners();
  }
}
