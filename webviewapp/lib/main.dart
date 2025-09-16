import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Taiwan Delivery',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const WebviewHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class WebviewHomePage extends StatefulWidget {
  const WebviewHomePage({super.key});

  @override
  State<WebviewHomePage> createState() => _WebviewHomePageState();
}

class _WebviewHomePageState extends State<WebviewHomePage> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) => NavigationDecision.navigate,
        ),
      )
      ..loadRequest(Uri.parse('https://www.taiwandelivery.com'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('台灣外送 TaiwanDelivery'),
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
