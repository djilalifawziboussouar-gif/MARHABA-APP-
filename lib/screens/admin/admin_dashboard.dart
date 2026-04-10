import 'package:flutter/material.dart';
import 'admin_statistics.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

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
            onPressed: () => Navigator.of(context).pushReplacementNamed('/login'),
          ),
        ],
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          _buildAdminCard(context, 'Ajouter site', Icons.add_location_alt, Colors.blue, () {}),
          _buildAdminCard(context, 'Modifier site', Icons.edit_location, Colors.orange, () {}),
          _buildAdminCard(context, 'Supprimer site', Icons.delete_forever, Colors.red, () {}),
          _buildAdminCard(context, 'Gérer utilisateur', Icons.people, Colors.green, () {}),
          _buildAdminCard(context, 'Modérer avis', Icons.rate_review, Colors.purple, () {}),
          _buildAdminCard(context, 'Système de points', Icons.stars, Colors.amber, () {}),
          _buildAdminCard(context, 'Gérer notification', Icons.notifications, Colors.teal, () {}),
          _buildAdminCard(context, 'Statistiques', Icons.bar_chart, Colors.indigo, () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminStatisticsScreen()));
          }),
        ],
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
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
