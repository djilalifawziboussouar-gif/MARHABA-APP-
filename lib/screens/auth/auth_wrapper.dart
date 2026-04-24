import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../navigation/main_navigation.dart';
import '../admin/admin_dashboard.dart';
import 'logo_splash.dart';
import 'get_started_screen.dart';

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool _showInitialSplash = true;

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _showInitialSplash = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_showInitialSplash) {
      return const LogoSplash();
    }

    return Consumer<AuthProvider>(
      builder: (context, authProvider, _) {
        // If the user is logged in
        if (authProvider.user != null) {
          // If the user is an admin, show the Admin Dashboard
          if (authProvider.isAdmin) {
            return const AdminDashboard();
          }
          // Otherwise, show the main application navigation
          return const MainNavigation();
        }

        // If the user is not logged in, show the Get Started Screen
        return const GetStartedScreen();
      },
    );
  }
}
