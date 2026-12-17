import 'package:flutter/material.dart';

import 'screens/auth_screens.dart';
import 'screens/home_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/tracking_screens.dart';
import 'screens/vehicle_screens.dart';
import 'theme/app_theme.dart';
import 'widgets/shared_widgets.dart';

void main() {
  runApp(const SafeCarApp());
}

class SafeCarApp extends StatelessWidget {
  const SafeCarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Eagle Motors',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        '/onboarding': (_) => const OnboardingScreen(),
        '/sign-in': (_) => const SignInScreen(),
        '/register': (_) => const RegisterScreen(),
        '/otp': (_) => const OtpScreen(),
        '/permissions': (_) => const PermissionsScreen(),
        '/home': (_) => const HomeScreen(),
        '/tracking': (_) => const LiveTrackingScreen(),
        '/saved-parking': (_) => const SavedParkingScreen(),
        '/add-vehicle': (_) => const AddVehicleScreen(),
        '/vehicle-details': (_) => const VehicleDetailsScreen(),
        '/my-vehicle': (_) => const MyVehicleScreen(),
        '/trips': (_) => const PlaceholderScreen(title: 'Trips'),
        '/alerts': (_) => const PlaceholderScreen(title: 'Alerts'),
        '/profile': (_) => const PlaceholderScreen(title: 'Profile'),
      },
    );
  }
}
