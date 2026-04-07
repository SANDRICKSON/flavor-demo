import 'package:flavor_demo/flavors/flavor_config.dart';
import 'package:flavor_demo/flutter_app.dart';
import 'package:flutter/material.dart';

void mainCommon({required Flavor flavor, required String baseUrl,required String name}){
  FlavorConfig(flavor: flavor, baseUrl: baseUrl, name: name);
  runApp(FlutterApp());
}