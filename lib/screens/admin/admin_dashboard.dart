import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/admin/admin_provider.dart';
import 'manage_sites_screen.dart';
import 'manage_users_screen.dart';
import 'points_config_screen.dart';
import 'secret_sites_screen.dart';
import 'moderate_reviews_screen.dart';
import 'statistics_screen.dart';
import 'notifications_screen.dart';
import '../auth/login_screen.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  void _logout(BuildContext context) async {
    await Provider.of<AdminProvider>(context, listen: false).logout();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard', style: TextStyle(fontFamily: 'Poppins')),
        backgroundColor: const Color(0xFF006D77),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/login.jpg"),
            fit: BoxFit.cover,
            opacity: 0.1, // very subtle background
          ),
        ),
        child: GridView.count(
          padding: const EdgeInsets.all(16),
          crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          children: [
            _buildAdminCard(context, 'Gérer les sites', Icons.location_city, Colors.blue, 
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ManageSitesScreen()))),
            _buildAdminCard(context, 'Gérer les utilisateurs', Icons.people, Colors.green, 
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ManageUsersScreen()))),
            _buildAdminCard(context, 'Modérer les avis', Icons.rate_review, Colors.purple, 
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ModerateReviewsScreen()))),
            _buildAdminCard(context, 'Système de points', Icons.stars, Colors.amber, 
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PointsConfigScreen()))),
            _buildAdminCard(context, 'Lieux Secrets', Icons.lock_open, Colors.deepOrange, 
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SecretSitesScreen()))),
            _buildAdminCard(context, 'Notifications', Icons.notifications, Colors.teal, 
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen()))),
            _buildAdminCard(context, 'Statistiques', Icons.bar_chart, Colors.indigo, 
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StatisticsScreen()))),
          ],
        ),
      ),
    );
  }

  Widget _buildAdminCard(BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
