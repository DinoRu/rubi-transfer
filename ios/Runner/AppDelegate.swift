import CoreTelephony
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    let controller: FlutterViewController = window?.rootViewController as! FlutterViewController
    let countryChannel = FlutterMethodChannel(
      name: "com.rubipay.app/country",
      binaryMessenger: controller.binaryMessenger
    )

    countryChannel.setMethodCallHandler({
      [weak self]
      (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in

      switch call.method {
      case "getCountryFromSim":
        if let countryCode = self?.getCountryFromSim() {
          result(countryCode)
        } else {
          result(
            FlutterError(
              code: "UNAVAILABLE",
              message: "Code pays non disponible",
              details: nil
            ))
        }

      case "isEmulator":
        let isSimulator = self?.isSimulator() ?? false
        result(isSimulator)

      default:
        result(FlutterMethodNotImplemented)
      }
    })

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  /**
   * Obtient le code pays ISO depuis la carte SIM
   * Retourne le code pays (ex: "CI", "SN", etc.) ou nil
   */
  private func getCountryFromSim() -> String? {
    let networkInfo = CTTelephonyNetworkInfo()

    // iOS 12+ : Utiliser serviceSubscriberCellularProviders (multi-SIM)
    if #available(iOS 12.0, *) {
      if let carriers = networkInfo.serviceSubscriberCellularProviders {
        for (_, carrier) in carriers {
          if let countryCode = carrier.isoCountryCode {
            return countryCode.uppercased()
          }
        }
      }
    } else {
      // iOS 11 et inférieur : Utiliser subscriberCellularProvider
      if let carrier = networkInfo.subscriberCellularProvider {
        if let countryCode = carrier.isoCountryCode {
          return countryCode.uppercased()
        }
      }
    }

    return nil
  }

  /**
   * Détecte si l'app tourne sur le Simulateur iOS
   * Retourne true si simulateur, false sinon
   */
  private func isSimulator() -> Bool {
    #if targetEnvironment(simulator)
      return true
    #else
      return false
    #endif
  }
}
