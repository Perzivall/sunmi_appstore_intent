import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:sunmi_appstore_intent/sunmi_appstore_intent.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _platformVersion = 'Unknown';
  final _sunmiAppstoreIntentPlugin = SunmiAppStoreIntent();

  @override
  void initState() {
    super.initState();
    initPlatformState();
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initPlatformState() async {
    String platformVersion;
    // Platform messages may fail, so we use a try/catch PlatformException.
    // We also handle the message potentially returning null.
    /*
    try {
      platformVersion =
          await _sunmiAppstoreIntentPlugin.getPlatformVersion() ?? 'Unknown platform version';
    } on PlatformException {
      platformVersion = 'Failed to get platform version.';
    }
    */
    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) return;

    //setState(() {
    //  _platformVersion = platformVersion;
    //});
  }

  TextEditingController controllerText = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Plugin example app'),
        ),
        body: Center(
          child: Column(
            children: [
              TextField(
                controller: controllerText,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    gapPadding: 8
                  )
                ),
              ),
              Center(
                child: FloatingActionButton.extended(onPressed: () async {
                  var result = await SunmiAppStoreIntent().openSunmiAppStorePackage(controllerText.text);
                  print(result ?? 'Falha');
                }, label: Text('Clique para abrir a loja'), icon: Icon(Icons.smart_button)),
              )
            ],
          ),
        ),

      ),
    );
  }
}
