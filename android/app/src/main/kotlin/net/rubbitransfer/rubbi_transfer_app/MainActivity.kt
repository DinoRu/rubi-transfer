package net.rubbitransfer.rubbi_transfer_app

import io.flutter.embedding.android.FlutterActivity
import android.os.Build
import android.content.Context
import android.telephony.TelephonyManager
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.rubipay.app/country"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "getCountryFromSim" -> {
                    val countryCode = getCountryFromSim()
                    if (countryCode != null) {
                        result.success(countryCode)
                    } else {
                        result.error("UNAVAILABLE", "Code pays non disponible", null)
                    }
                }
                "isEmulator" -> {
                    val isEmulator = isEmulator()
                    result.success(isEmulator)
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }

    /**
     * Obtient le code pays ISO depuis la carte SIM
     * Retourne le code pays (ex: "CI", "SN", etc.) ou null
     */
    private fun getCountryFromSim(): String? {
        try {
            val telephonyManager = getSystemService(Context.TELEPHONY_SERVICE) as TelephonyManager
            
            // Méthode 1 : Code ISO de la SIM (le plus fiable)
            val simCountry = telephonyManager.simCountryIso
            if (!simCountry.isNullOrEmpty()) {
                return simCountry.uppercase()
            }

            // Méthode 2 : Code ISO du réseau (fallback si pas de SIM)
            val networkCountry = telephonyManager.networkCountryIso
            if (!networkCountry.isNullOrEmpty()) {
                return networkCountry.uppercase()
            }

            return null
        } catch (e: Exception) {
            e.printStackTrace()
            return null
        }
    }

    /**
     * Détecte si l'app tourne sur un émulateur
     * Retourne true si émulateur, false sinon
     */
    private fun isEmulator(): Boolean {
        return (Build.BRAND.startsWith("generic") && Build.DEVICE.startsWith("generic"))
                || Build.FINGERPRINT.startsWith("generic")
                || Build.FINGERPRINT.startsWith("unknown")
                || Build.HARDWARE.contains("goldfish")
                || Build.HARDWARE.contains("ranchu")
                || Build.MODEL.contains("google_sdk")
                || Build.MODEL.contains("Emulator")
                || Build.MODEL.contains("Android SDK built for x86")
                || Build.MANUFACTURER.contains("Genymotion")
                || Build.PRODUCT.contains("sdk_google")
                || Build.PRODUCT.contains("google_sdk")
                || Build.PRODUCT.contains("sdk")
                || Build.PRODUCT.contains("sdk_x86")
                || Build.PRODUCT.contains("vbox86p")
                || Build.PRODUCT.contains("emulator")
                || Build.PRODUCT.contains("simulator")
    }
}
