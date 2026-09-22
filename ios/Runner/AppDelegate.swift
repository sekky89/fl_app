import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    let channel = FlutterMethodChannel(
      name: "fl_app/configuration",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "load":
        let info = Bundle.main.infoDictionary ?? [:]
        result([
          "flavor": info["AppFlavor"] as? String ?? "",
          "apiBaseUrl": info["ApiBaseUrl"] as? String ?? "",
          "auth0Domain": info["Auth0Domain"] as? String ?? "",
          "auth0ClientId": info["Auth0ClientId"] as? String ?? "",
        ])
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }
}
