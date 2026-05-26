import 'package:flutter/material.dart';
import 'package:vitala_app/core/routing/router_generator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: RouterGenerator.mainRoutingInOurApp,
    );
  }
}