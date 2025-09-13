
import 'sunmi_appstore_intent_platform_interface.dart';

// github.com/perzivall
class SunmiAppStoreIntent {
  Future<String?> openSunmiAppStorePackage(String appPackageName) async {
    final String? result = await SunmiAppstoreIntentPlatform.instance.openSunmiAppStorePackage(appPackageName);
    return result;
  }
}
