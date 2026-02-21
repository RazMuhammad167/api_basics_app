import 'package:api_basics_app/presentation/widget/image_upload_provider.dart';
import 'package:api_basics_app/presentation/widget/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import your Screens
import 'package:api_basics_app/presentation/screens/home_screen.dart';

import 'data/api_service.dart';
import 'data/user_api_service.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        // Injection for Task 6.2 & 6.3
        ChangeNotifierProvider(
          create: (_) => UserProvider(UserApiService()),
        ),
        // Injection for Task 6.4
        ChangeNotifierProvider(
          create: (_) => ImageUploadProvider(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.blueAccent,
      ),
      home: const HomeScreen(),
    );
  }
}