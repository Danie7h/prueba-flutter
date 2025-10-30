import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:register_user/routes/app_pages.dart';
import 'package:register_user/routes/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => GetMaterialApp(
    debugShowCheckedModeBanner: false,
    onGenerateTitle: (BuildContext context) => 'Register User',
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      textTheme: Theme.of(
        context,
      ).textTheme.apply(bodyColor: Colors.blueAccent),
    ),
    defaultTransition: Transition.cupertino,
    initialRoute: Routes.signUp.value,
    getPages: AppPages.routes,
  );
}
