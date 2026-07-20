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
      case "outboxDirectory":
        do {
          let base = try FileManager.default.url(
            for: .applicationSupportDirectory,
            in: .userDomainMask,
            appropriateFor: nil,
            create: true
          )
          let directory = base.appendingPathComponent("outbox", isDirectory: true)
          try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
          var values = URLResourceValues()
          values.isExcludedFromBackup = true
          var mutableDirectory = directory
          try mutableDirectory.setResourceValues(values)
          result(directory.path)
        } catch {
          result(FlutterError(code: "outbox_directory", message: error.localizedDescription, details: nil))
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }
}
