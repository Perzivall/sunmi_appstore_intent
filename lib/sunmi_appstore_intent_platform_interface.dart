import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'sunmi_appstore_intent_method_channel.dart';

abstract class SunmiAppstoreIntentPlatform extends PlatformInterface {
  /// Constructs a SunmiAppstoreIntentPlatform.
  SunmiAppstoreIntentPlatform() : super(token: _token);

  static final Object _token = Object();

  static SunmiAppstoreIntentPlatform _instance = MethodChannelSunmiAppstoreIntent();

  /// The default instance of [SunmiAppstoreIntentPlatform] to use.
  ///
  /// Defaults to [MethodChannelSunmiAppstoreIntent].
  static SunmiAppstoreIntentPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [SunmiAppstoreIntentPlatform] when
  /// they register themselves.
  static set instance(SunmiAppstoreIntentPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> openSunmiAppStorePackage(String packageName){
    // github.com/perzivall
    throw UnimplementedError('openSunmiAppStorePackage() has not been implemented');
  }
}
