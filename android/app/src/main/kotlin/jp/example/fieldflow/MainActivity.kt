package jp.example.fieldflow

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "fl_app/configuration")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "load" -> result.success(
                        mapOf(
                            "flavor" to BuildConfig.APP_FLAVOR,
                            "apiBaseUrl" to BuildConfig.API_BASE_URL,
                            "auth0Domain" to BuildConfig.AUTH0_DOMAIN,
                            "auth0ClientId" to BuildConfig.AUTH0_CLIENT_ID,
                        ),
                    )
                    "outboxDirectory" -> result.success(noBackupFilesDir.absolutePath)
                    else -> result.notImplemented()
                }
            }
    }
}
