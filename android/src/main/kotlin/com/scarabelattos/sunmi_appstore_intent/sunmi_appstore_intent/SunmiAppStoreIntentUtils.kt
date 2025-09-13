package com.scarabelattos.sunmi_appstore_intent.sunmi_appstore_intent

import android.content.Intent
import android.net.Uri
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import android.content.Context

// github.com/perzivall
class SunmiAppStoreIntentUtils( private val context: android.content.Context) {
     public fun openAppDetail(packageName: String) {
        val intent = Intent(Intent.ACTION_VIEW).apply {
            data = Uri.parse("market://woyou.market/appDetail?packageName=$packageName")
            setClassName("woyou.market", "com.sunmi.appstore.activity.AppDetailActivity")
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        }
        context.startActivity(intent)
    }
}

