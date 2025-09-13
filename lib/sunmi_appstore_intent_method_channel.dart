import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'sunmi_appstore_intent_platform_interface.dart';

/// An implementation of [SunmiAppstoreIntentPlatform] that uses method channels.
class MethodChannelSunmiAppstoreIntent extends SunmiAppstoreIntentPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('sunmi_appstore_intent');

  @override
  Future<String?> openSunmiAppStorePackage(String appPackageName) async {
    late String? result;
    try{
      // github.com/perzivall
      result = await methodChannel.invokeMethod<String>('openAppDetail', {'packageName': appPackageName});
      return result;
    }catch(e){
      print('Erro ao executar openSunmiAppStorePackage. E => $e');
      return ('Erro ao executar openSunmiAppStorePackage. $e');
    }
  }
}
