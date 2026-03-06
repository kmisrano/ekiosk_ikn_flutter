import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';


class WebView extends StatefulWidget {
  final String url;
  const WebView({super.key, required this.url});

  @override
  State<WebView> createState() => _WebViewState();
}   

class _WebViewState extends State<WebView> {

  @override
    Widget build(BuildContext context) {
            var controller = WebViewController()
    ..setJavaScriptMode(JavaScriptMode.unrestricted)
    ..setNavigationDelegate(
        NavigationDelegate(
        onProgress: (int progress) {
            // Update loading bar.
        },
        onPageStarted: (String url) {},
        onPageFinished: (String url) {},
        onHttpError: (HttpResponseError error) {},
        onWebResourceError: (WebResourceError error) {},
        onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('https://www.google.com/')) {
            return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
        },
        ),
    )
    ..loadRequest(Uri.parse(widget.url));
    return WebViewWidget(controller: controller);
  }
}
