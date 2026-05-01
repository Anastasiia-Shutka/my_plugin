import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'my_flashlight_method_channel.dart';

abstract class MyFlashlightPlatform extends PlatformInterface {
  /// Constructs a MyFlashlightPlatform.
  MyFlashlightPlatform() : super(token: _token);

  static final Object _token = Object();

  static MyFlashlightPlatform _instance = MethodChannelMyFlashlight();

  /// The default instance of [MyFlashlightPlatform] to use.
  ///
  /// Defaults to [MethodChannelMyFlashlight].
  static MyFlashlightPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [MyFlashlightPlatform] when
  /// they register themselves.
  static set instance(MyFlashlightPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
