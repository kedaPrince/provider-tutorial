import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_tutorial/Screens/home/home_screen.dart';
import 'package:riverpod_tutorial/routes/route_names.dart';

import '../Screens/onboarding/views/onboarding_screen1.dart';
import '../Screens/splash/splash_screen.dart';

class RouteHelper {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings){
    switch (settings.name){
      //all pages here as a case
      case RouteNames.splashScreen:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case RouteNames.onboardingScreen:
        return MaterialPageRoute(builder: (_)=> const OnboardingScreen1());

      case RouteNames.homeScreen:
        return MaterialPageRoute(builder: (_)=> const HomeScreen());
        
      default:
        return MaterialPageRoute(
            builder: (_)=> const Scaffold(
              body: Center(child: Text('Route not Found'),),
            )
        );
    }
  
    
  }
}