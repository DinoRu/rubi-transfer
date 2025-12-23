import 'package:rubipay/core/api/api_config.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';

/// Helper pour ouvrir les URLs web d'authentification
class WebAuthHelper {
  /// URL de base pour les pages web
  /// - Émulateur Android: http://10.0.2.2:8000/web
  /// - iOS Simulator: http://localhost:8000/web
  /// - Web (Flutter web): http://localhost:8000/web
  /// - PRODUCTION: https://web.rubitransfer.com

  static String get baseUrl => ApiConfig.webBaseUrl;

  /// Ouvrir la page "Mot de passe oublié"
  static Future<bool> openForgotPassword(BuildContext context) async {
    final url = '$baseUrl/forgot-password';
    // final url = 'https://google.com';
    return await _openUrl(context, url, 'Mot de passe oublié');
  }

  /// Ouvrir la page de réinitialisation avec token
  static Future<bool> openResetPassword(
    BuildContext context,
    String token,
  ) async {
    final url = '$baseUrl/reset-password?token=$token';
    return await _openUrl(context, url, 'Réinitialisation');
  }

  /// Ouvrir la page de vérification d'email avec token
  static Future<bool> openVerifyEmail(
    BuildContext context,
    String token,
  ) async {
    final url = '$baseUrl/verify-email?token=$token';
    return await _openUrl(context, url, 'Vérification email');
  }

  /// Ouvrir une URL dans le navigateur
  /// Ouvrir une URL dans le navigateur
  static Future<bool> _openUrl(
    BuildContext context,
    String url,
    String actionName,
  ) async {
    try {
      print('🌐 Tentative d\'ouverture: $url');
      final uri = Uri.parse(url);

      // Essayer de lancer directement sans vérifier canLaunchUrl
      try {
        final launched = await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
          webViewConfiguration: const WebViewConfiguration(
            enableJavaScript: true,
            enableDomStorage: true,
          ),
        );

        if (launched) {
          print('✅ $actionName: URL ouverte avec succès');
          return true;
        } else {
          print('❌ $actionName: Échec du lancement de l\'URL');
          _showError(context, 'Impossible d\'ouvrir le navigateur');
          return false;
        }
      } catch (e) {
        // Si launchUrl échoue, essayer l'ancienne méthode
        print('⚠️ launchUrl a échoué, essai avec launch...');
        try {
          final launched = await launch(url);
          if (launched) {
            print('✅ $actionName: URL ouverte avec succès (via launch)');
            return true;
          }
        } catch (e2) {
          print('❌ Échec avec launch: $e2');
        }

        _showError(context, 'Aucune application ne peut ouvrir cette URL');
        return false;
      }
    } catch (e) {
      print('❌ $actionName: Erreur - $e');
      _showError(context, 'Une erreur est survenue');
      return false;
    }
  }

  /// Afficher une erreur
  static void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

/// Extension sur BuildContext pour faciliter l'utilisation
extension WebAuthExtension on BuildContext {
  /// Ouvrir "Mot de passe oublié"
  Future<bool> openForgotPassword() => WebAuthHelper.openForgotPassword(this);

  /// Ouvrir la réinitialisation avec token
  Future<bool> openResetPassword(String token) =>
      WebAuthHelper.openResetPassword(this, token);

  /// Ouvrir la vérification d'email avec token
  Future<bool> openVerifyEmail(String token) =>
      WebAuthHelper.openVerifyEmail(this, token);
}
