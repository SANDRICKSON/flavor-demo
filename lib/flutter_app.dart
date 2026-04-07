import 'package:flavor_demo/flavors/flavor_config.dart';
import 'package:flutter/material.dart';

class FlutterApp extends StatelessWidget {
  const FlutterApp({super.key});

  @override
  Widget build(BuildContext context) {
      return MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            title: Text('Flutter App - ${FlavorConfig.instance.name}'),
          ),
          body: Center(
            child: Text('Flutter App - ${FlavorConfig.instance.baseUrl}'),
          ),
        ),
      );
  }
}
