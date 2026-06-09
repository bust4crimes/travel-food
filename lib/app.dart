import 'package:flutter/material.dart';
import 'features/explore/presentation/screens/food_map_screen.dart';

class IslaExploreApp extends StatelessWidget {
  const IslaExploreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IslaExplore',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF6B35),
          primary: const Color(0xFFFF6B35),
          secondary: const Color(0xFF008080),
          surface: Colors.white,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const FoodMapScreen(),
    );
  }
}
