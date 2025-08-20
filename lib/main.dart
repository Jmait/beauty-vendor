import 'package:beauty_connect_vendor/core/viewModels/page_navigation_vm.dart';
import 'package:beauty_connect_vendor/core/viewModels/provider_arch/locator.dart';
import 'package:beauty_connect_vendor/routes.dart';
import 'package:beauty_connect_vendor/src/screens/onboarding/welcome.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'src/screens/onboarding/first_intro.dart';

void main() async {
  initializedLocator();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PageNavigationViewModel())
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Beauty Connect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        brightness: Brightness.light,
      
        // Set the default background color to white
        scaffoldBackgroundColor: Colors.white,
      ),
      home:  OnboardingScreen(),
      onGenerateRoute: (settings) => generateRoute(settings),
    );
  }
}
