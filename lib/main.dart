import 'package:flutter/material.dart';
import 'package:salon_management/domain/routes/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Salon Management System',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        fontFamily: 'urbanist',
        useMaterial3: true
      ),
      routes: AppRoutes.getRoutes(),
      initialRoute: AppRoutes.splash_page,
    );
  }
}