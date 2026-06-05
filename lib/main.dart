import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:vitala_app/core/routing/router_generator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: RouterGenerator.mainRoutingInOurApp,
          // يمكنك إضافة theme لاحقاً
          // theme: ThemeData(...),
        );
      },
    );
  }
}



