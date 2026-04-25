// lib/main.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/favori_provider.dart';
import 'providers/region_provider.dart';
import 'providers/site_provider.dart';
import 'providers/wilaya_provider.dart';
import 'providers/admin/admin_provider.dart';
import 'providers/admin/sites_admin_provider.dart';
import 'providers/admin/users_admin_provider.dart';
import 'providers/admin/reviews_admin_provider.dart';
import 'providers/admin/statistics_provider.dart';
import 'providers/admin/notifications_provider.dart';
import 'screens/auth/auth_wrapper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MarhabaApp());
}

class MarhabaApp extends StatelessWidget {
  const MarhabaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => RegionProvider()),
        ChangeNotifierProvider(create: (_) => WilayaProvider()),
        ChangeNotifierProvider(create: (_) => SiteProvider()),
        ChangeNotifierProvider(create: (_) => FavoriProvider()),
        ChangeNotifierProvider(create: (_) => AdminProvider()),
        ChangeNotifierProvider(create: (_) => SitesAdminProvider()),
        ChangeNotifierProvider(create: (_) => UsersAdminProvider()),
        ChangeNotifierProvider(create: (_) => ReviewsAdminProvider()),
        ChangeNotifierProvider(create: (_) => StatisticsProvider()),
        ChangeNotifierProvider(create: (_) => NotificationsProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Marhaba',
        home: const AuthWrapper(),
      ),
    );
  }
}