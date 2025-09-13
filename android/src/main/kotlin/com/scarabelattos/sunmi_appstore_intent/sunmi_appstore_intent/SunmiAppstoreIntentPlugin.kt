package com.scarabelattos.sunmi_appstore_intent.sunmi_appstore_intent

import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import com.scarabelattos.sunmi_appstore_intent.sunmi_appstore_intent.SunmiAppStoreIntentUtils

/** SunmiAppstoreIntentPlugin */
class SunmiAppstoreIntentPlugin: FlutterPlugin, MethodCallHandler {
  /// The MethodChannel that will the communication between Flutter and native Android
  ///
  /// This local reference serves to register the plugin with the Flutter Engine and unregister it
  /// when the Flutter Engine is detached from the Activity
  private lateinit var channel : MethodChannel
  private lateinit var sunmiAppstoreIntentUtils: SunmiAppStoreIntentUtils
  override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
    channel = MethodChannel(flutterPluginBinding.binaryMessenger, "sunmi_appstore_intent")
    channel.setMethodCallHandler(this)
    sunmiAppstoreIntentUtils = SunmiAppStoreIntentUtils(flutterPluginBinding.applicationContext)

  }

  override fun onMethodCall(call: MethodCall, result: Result) {
    // github.com/perzivall
    if (call.method == "openAppDetail") {
      val packageName = call.argument<String>("packageName")
      if (packageName != null) {
        sunmiAppstoreIntentUtils.openAppDetail(packageName)
        result.success("Sucess")
      } else {
        result.error("INVALID_ARGUMENT", "Package name is null", null)
      }
    } else {
      result.notImplemented()
    }
  }

  override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
    channel.setMethodCallHandler(null)
  }
}
