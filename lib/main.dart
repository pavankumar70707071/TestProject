import 'dart:convert';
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
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Flutter + HTML Example")),
        body: const MyHtmlView(),
      ),
    );
  }
}

class MyHtmlView extends StatefulWidget {
  const MyHtmlView({super.key});

  @override
  State<MyHtmlView> createState() => _MyHtmlViewState();
}

class _MyHtmlViewState extends State<MyHtmlView> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    const String htmlData = """
      <!DOCTYPE html>
      <html>
        <head>
          <style>
            body {
              font-family: Arial, sans-serif;
              text-align: center;
              margin-top: 50px;
            }
            h1 {
              color: blue;
            }
            p {
              color: grey;
            }
          </style>
        </head>
        <body>
          <h1>Hello World from HTML!</h1>
          <p>This HTML is rendered inside a Flutter app using WebView.</p>
          <button onclick="alert('Hello from HTML Button!')">Click Me</button>
        </body>
      </html>
    """;

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.dataFromString(
        htmlData,
        mimeType: 'text/html',
        encoding: Encoding.getByName('utf-8'),
      ));
  }

  @override
  Widget build(BuildContext context) {
    return WebViewWidget(controller: _controller);
  }
}
