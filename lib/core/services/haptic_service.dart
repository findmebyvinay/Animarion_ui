import 'package:flutter/services.dart';

class HapticService {
  static void lightImpapct(){
    HapticFeedback.lightImpact();
  }
  static void mediumImpact(){
    HapticFeedback.mediumImpact();
  }

  static void heavyImpact(){
    HapticFeedback.heavyImpact();
  }

  static void selectionClick(){
    HapticFeedback.selectionClick();
  }
}