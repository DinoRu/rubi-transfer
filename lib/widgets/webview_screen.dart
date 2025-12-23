import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:go_router/go_router.dart';

class WebViewScreen extends StatefulWidget {
  final String url;
  final String title;

  const WebViewScreen({super.key, required this.url, required this.title});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late final WebViewController controller;
  bool isLoading = true;
  bool isClosing = false;

  final Set<String> successTriggers = {
    "reset-success",
    "verify-success",
    "email-confirmed",
  };

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            setState(() => isLoading = true);
          },
          onPageFinished: (url) async {
            setState(() => isLoading = false);

            // 🔥 Détection automatique
            for (final trigger in successTriggers) {
              if (url.contains(trigger) && !isClosing) {
                isClosing = true;

                // ⚠️ MUST: D'abord fermer le WebView
                WidgetsBinding.instance.addPostFrameCallback((_) async {
                  if (mounted) {
                    context.pop(); // Ferme le WebView proprement
                  }

                  // ⚠️ Puis, dans un autre frame, naviguer
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted) context.go('/login');
                  });
                });
              }
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: const Icon(Icons.close),
        ),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: controller),
          if (isLoading)
            Container(
              color: Colors.white.withOpacity(0.1),
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}

class WebViewArgs {
  final String url;
  final String title;

  WebViewArgs({required this.url, required this.title});
}
