import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() => runApp(QRCodeGeneratorApp());

class QRCodeGeneratorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('QR Code Generator'),
        ),
        body: Center(
          child: QRCodeGenerator(),
        ),
      ),
    );
  }
}

class QRCodeGenerator extends StatefulWidget {
  @override
  _QRCodeGeneratorState createState() => _QRCodeGeneratorState();
}

class _QRCodeGeneratorState extends State<QRCodeGenerator> {
  final TextEditingController _textEditingController = TextEditingController();
  String _qrData = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            controller: _textEditingController,
            decoration: InputDecoration(labelText: 'Enter text for QR code'),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _qrData = _textEditingController.text;
            });
          },
          child: Text('Generate QR Code'),
        ),
        if (_qrData.isNotEmpty)
          QrImage(
            data: _qrData,
            version: QrVersions.auto,
            size: 200.0,
          ),
      ],
    );
  }
}
