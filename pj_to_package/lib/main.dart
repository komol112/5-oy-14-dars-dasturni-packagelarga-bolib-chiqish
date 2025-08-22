import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pj_to_package/home_screen.dart';

void main(List<String> args) {
  runApp(MyApp());
}

GoRouter _routes = GoRouter(
  initialLocation: HomeScreen.path,
  routes: [
    GoRoute(path: HomeScreen.path, builder: (context, state) => HomeScreen()),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: _routes,
    );
  }
}
