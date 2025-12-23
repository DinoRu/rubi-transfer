import 'dart:async';
import 'package:app_links/app_links.dart';

/// Service moderne pour gérer les deep links
/// Compatible avec :
/// - schéma custom : rubitransfer://
/// - app links : https://web.rubitransfer.com/...
class DeepLinkService {
  static final DeepLinkService _instance = DeepLinkService._internal();
  factory DeepLinkService() => _instance;
  DeepLinkService._internal();

  final AppLinks _appLinks = AppLinks();
  StreamSubscription<Uri>? _sub;
  Function(DeepLinkRoute)? _onDeepLink;

  /// Initialiser l’écoute
  Future<void> init({required Function(DeepLinkRoute) onDeepLink}) async {
    _onDeepLink = onDeepLink;

    // 1️⃣ Lien utilisé pour ouvrir l’application
    try {
      final Uri? initialLink = await _appLinks.getInitialLink();
      if (initialLink != null) {
        _handleUri(initialLink);
      }
    } catch (e) {
      print("❌ Error getting initial link: $e");
    }

    // 2️⃣ Lien reçu pendant que l’application est ouverte
    _sub = _appLinks.uriLinkStream.listen(
      (uri) => _handleUri(uri),
      onError: (error) => print("❌ Deep link stream error: $error"),
    );
  }

  /// Analyse et routage
  void _handleUri(Uri uri) {
    print("🔗 Deep link received: $uri");

    final route = DeepLinkRoute.fromUri(uri);

    print("➡️ Parsed route: $route");

    _onDeepLink?.call(route);
  }

  /// Stopper l’écoute
  void dispose() {
    _sub?.cancel();
  }
}

/// Modèle de route parsée
class DeepLinkRoute {
  final String route;
  final Map<String, String> params;

  DeepLinkRoute({required this.route, required this.params});

  /// Fabrique depuis un Uri
  factory DeepLinkRoute.fromUri(Uri uri) {
    final host = uri.host;
    final path = uri.path;
    final params = uri.queryParameters;

    print("🔍 Parsing: host=$host path=$path params=$params");

    // ---- SCHÉMA CUSTOM ----
    // rubitransfer://login
    if (uri.scheme == "rubitransfer") {
      switch (host) {
        case "login":
          return DeepLinkRoute(route: "/login", params: params);
        case "home":
          return DeepLinkRoute(route: "/home", params: params);
        case "verify-email":
          return DeepLinkRoute(route: "/verify-email", params: params);
        case "reset-password":
          return DeepLinkRoute(route: "/reset-password", params: params);
      }
    }

    // ---- APP LINKS HTTPS ----
    // https://web.rubitransfer.com/reset-password?token=123
    if (uri.scheme == "https") {
      if (path.contains("reset-password")) {
        return DeepLinkRoute(route: "/reset-password", params: params);
      }
      if (path.contains("verify-email")) {
        return DeepLinkRoute(route: "/verify-email", params: params);
      }
    }

    // ------- DEFAULT ------
    return DeepLinkRoute(route: "/login", params: {});
  }

  @override
  String toString() => "DeepLinkRoute(route: $route, params: $params)";
}
