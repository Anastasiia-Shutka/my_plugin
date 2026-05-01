import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

class MyFlashlight {
  static const MethodChannel _channel = MethodChannel('my_flashlight');

  static Future<bool?> onLight() async {
    try {
      final bool? result = await _channel.invokeMethod<bool>('onLight');
      return result;
    } catch (e) {
      debugPrint("Error when trying to turn on the flashlight: $e");
      return false;
    }
  }
}
