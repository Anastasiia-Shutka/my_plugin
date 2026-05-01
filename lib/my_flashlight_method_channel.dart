import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'my_flashlight_platform_interface.dart';

/// An implementation of [MyFlashlightPlatform] that uses method channels.
class MethodChannelMyFlashlight extends MyFlashlightPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('my_flashlight');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }
}
