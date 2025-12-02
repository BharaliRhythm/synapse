// lib/routes.dart
import 'package:flutter/material.dart';
import 'screens/my_profile.dart';
import 'screens/my_mind.dart';

class AppRoutes {
  static const String myProfile = '/my-profile';
  static const String myMind = '/my-mind';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case myProfile:
        return MaterialPageRoute(builder: (_) => const MyProfile());
      case myMind:
        return MaterialPageRoute(builder: (_) => const MyMind());
      default:
        return MaterialPageRoute(builder: (_) => const MyProfile());
    }
  }
}
