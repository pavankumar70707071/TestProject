// import 'dart:html' as html;
// import 'dart:js' as js;
// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatefulWidget {
//   @override
//   _MyAppState createState() => _MyAppState();
// }
//
// class _MyAppState extends State<MyApp> {
//   String statusMessage = "User Active";
//
//   @override
//   void initState() {
//     super.initState();
//     html.window.onMessage.listen((event) {
//       if (event.data == "logout") {
//         setState(() {
//           statusMessage = "User Logged Out Due to Inactivity";
//         });
//         print("Received logout event from JavaScript!");
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(title: Text("Flutter Web - Inactivity Detection")),
//         body: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 statusMessage,
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: () {
//                   resetInactivityTimer();
//                 },
//                 child: Text("Reset Inactivity Timer"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   void resetInactivityTimer() {
//     js.context.callMethod('resetTimer');
//   }
// }

//test------------------------------------------------------------------------------------------

// import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:flutter/material.dart';
// import 'dart:html' as html;
// import 'dart:ui' as ui;
// import 'dart:convert';
// import 'package:crypto/crypto.dart';
//
// void main() {
//   runApp(const MaterialApp(home: WebPaymentPage()));
// }
//
// class WebPaymentPage extends StatelessWidget {
//   const WebPaymentPage({super.key});
//
//   String generateSha1Hash({
//     required String timestamp,
//     required String merchantId,
//     required String orderId,
//     required String amount,
//     required String currency,
//     required String secret,
//   }) {
//     final baseString = '$timestamp.$merchantId.$orderId.$amount.$currency';
//     final firstHash = sha1.convert(utf8.encode(baseString)).toString();
//     final finalHash = sha1.convert(utf8.encode('$firstHash.$secret')).toString();
//     return finalHash;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     const viewId = 'web-payment-iframe';
//
//     const timestamp = '20250515130000';
//     const merchantId = 'dev252133387536765403';
//     const orderId = 'ORDER987654321';
//     const amount = '1';
//     const currency = 'EUR';
//     const secret = 'Zz95ERUNr2';
//
//     final sha1hash = generateSha1Hash(
//       timestamp: timestamp,
//       merchantId: merchantId,
//       orderId: orderId,
//       amount: amount,
//       currency: currency,
//       secret: secret,
//     );
//
//     final htmlContent = '''
//     <html>
//     <body onload="document.forms[0].submit()">
//       <form action="https://pay.sandbox.realexpayments.com/pay" method="POST" target="payment_frame">
//         <input type="hidden" name="TIMESTAMP" value="$timestamp">
//         <input type="hidden" name="MERCHANT_ID" value="$merchantId">
//         <input type="hidden" name="ACCOUNT" value="internet">
//         <input type="hidden" name="ORDER_ID" value="$orderId">
//         <input type="hidden" name="AMOUNT" value="$amount">
//         <input type="hidden" name="CURRENCY" value="$currency">
//         <input type="hidden" name="AUTO_SETTLE_FLAG" value="1">
//         <input type="hidden" name="HPP_VERSION" value="2">
//         <input type="hidden" name="HPP_CHANNEL" value="ECOM">
//         <input type="hidden" name="HPP_LANG" value="en">
//         <input type="hidden" name="HPP_CUSTOMER_EMAIL" value="test@example.com">
//         <input type="hidden" name="SHA1HASH" value="$sha1hash">
//         <input type="submit" value="Pay Now">
//       </form>
//       <iframe name="payment_frame" width="100%" height="600px" style="border:none;"></iframe>
//     </body>
//     </html>
//     ''';
//
//     if (kIsWeb) {
//       // ignore: undefined_prefixed_name
//       ui.platformViewRegistry.registerViewFactory(
//         viewId,
//             (int viewId) => html.IFrameElement()
//           ..srcdoc = htmlContent
//           ..style.border = 'none'
//           ..width = '100%'
//           ..height = '700',
//       );
//     }
//
//     return Scaffold(
//       backgroundColor: Colors.green,
//       appBar: AppBar(title: const Text('Realex Payment')),
//       body: Center(
//         child: Container(
//             height: 400,
//             width: 400,
//
//             child: const HtmlElementView(viewType: viewId)),
//       ),
//     );
//   }
// }



//test-------------------------------------------------------------------------------------

// import 'package:flutter/material.dart';
// import 'package:virtual_keyboard_multi_language/virtual_keyboard_multi_language.dart';
//
// void main() => runApp(MyApp());
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Virtual Keyboard Demo',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: MyHomePage(title: 'Virtual Keyboard Demo'),
//     );
//   }
// }
//
// class MyHomePage extends StatefulWidget {
//   final String title;
//   MyHomePage({Key? key, required this.title}) : super(key: key);
//
//   @override
//   _MyHomePageState createState() => _MyHomePageState();
// }
//
// class _MyHomePageState extends State<MyHomePage> {
//   // Holds the text that user typed.
//   String text = '';
//   // CustomLayoutKeys _customLayoutKeys;
//   // True if shift enabled.
//   bool shiftEnabled = false;
//
//   // is true will show the numeric keyboard.
//   bool isNumericMode = false;
//
//   late TextEditingController _controllerText;
//
//   @override
//   void initState() {
//     // _customLayoutKeys = CustomLayoutKeys();
//     _controllerText = TextEditingController();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.title),
//       ),
//       body: Center(
//         child: Column(
//           children: <Widget>[
//             Text(
//               text,
//               style: Theme.of(context).textTheme.bodyMedium,
//             ),
//             Text(
//               _controllerText.text,
//               style: TextStyle(color: Colors.red),
//             ),
//             SwitchListTile(
//               title: Text(
//                 'Keyboard Type = ' +
//                     (isNumericMode
//                         ? 'VirtualKeyboardType.Numeric'
//                         : 'VirtualKeyboardType.Alphanumeric'),
//               ),
//               value: isNumericMode,
//               onChanged: (val) {
//                 setState(() {
//                   isNumericMode = val;
//                 });
//               },
//             ),
//             Expanded(
//               child: Container(),
//             ),
//             Container(
//               color: Colors.deepPurple,
//               child: VirtualKeyboard(
//                   height: 300,
//                   //width: 500,
//                   textColor: Colors.white,
//                   textController: _controllerText,
//                   //customLayoutKeys: _customLayoutKeys,
//                   defaultLayouts: [VirtualKeyboardDefaultLayouts.English],
//                   //reverseLayout :true,
//                   type: isNumericMode
//                       ? VirtualKeyboardType.Numeric
//                       : VirtualKeyboardType.Alphanumeric,
//                   postKeyPress: _onKeyPress),
//             )
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// Fired when the virtual keyboard key is pressed.
//   _onKeyPress(VirtualKeyboardKey key) {
//     if (key.keyType == VirtualKeyboardKeyType.String) {
//       text = text + ((shiftEnabled ? key.capsText : key.text) ?? '');
//     } else if (key.keyType == VirtualKeyboardKeyType.Action) {
//       switch (key.action) {
//         case VirtualKeyboardKeyAction.Backspace:
//           if (text.length == 0) return;
//           text = text.substring(0, text.length - 1);
//           break;
//         case VirtualKeyboardKeyAction.Return:
//           text = text + '\n';
//           break;
//         case VirtualKeyboardKeyAction.Space:
//           text = text + (key.text ?? '');
//           break;
//         case VirtualKeyboardKeyAction.Shift:
//           shiftEnabled = !shiftEnabled;
//           break;
//         default:
//       }
//     }
//     // Update the screen
//     setState(() {});
//   }
// }
