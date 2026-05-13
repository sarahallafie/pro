import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:my_project1/providers/app_state_provider.dart';
import 'package:my_project1/providers/auth_provider.dart';
import 'package:my_project1/screen/splash/splash_screen.dart';

class AppStarter extends StatelessWidget {
  const AppStarter({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<AppStateProvider, AuthProvider>(
      builder: (context, appState, auth, child) {
        if (!appState.isInitialized) {
          appState.initializeApp();
          auth.initializeAuth();

          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        return const SplashScreen();
      },
    );
  }
}