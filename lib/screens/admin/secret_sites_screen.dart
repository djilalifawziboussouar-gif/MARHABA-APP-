import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/admin/sites_admin_provider.dart';
import '../../models/site_touristique.dart';

class SecretSitesScreen extends StatelessWidget {
  const SecretSitesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Secret Sites', style: TextStyle(fontFamily: 'Poppins')),
        backgroundColor: const Color(0xFF006D77),
        foregroundColor: Colors.white,
      ),
      body: Consumer<SitesAdminProvider>(
        builder: (context, provider, child) {
          if (provider.sites.isEmpty) {
            return const Center(child: Text('No sites found.'));
          }

          final secretSites = provider.sites.where((s) => s.isSecret).toList();
          final normalSites = provider.sites.where((s) => !s.isSecret).toList();

          return ListView(
            children: [
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('Secret Sites', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Poppins')),
              ),
              ...secretSites.map((site) => _buildSiteTile(context, site, provider)),
              const Divider(),
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('Normal Sites', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Poppins')),
              ),
              ...normalSites.map((site) => _buildSiteTile(context, site, provider)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSiteTile(BuildContext context, SiteTouristique site, SitesAdminProvider provider) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: AssetImage(site.imagePath.isNotEmpty ? site.imagePath : 'assets/images/GetStarted.jpg'),
        onBackgroundImageError: (_, __) {},
      ),
      title: Text(site.name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text('Required Points: ${site.requiredPoints}'),
      trailing: Switch(
        value: site.isSecret,
        onChanged: (bool value) {
          _showRequiredPointsDialog(context, site, value, provider);
        },
      ),
    );
  }

  void _showRequiredPointsDialog(BuildContext context, SiteTouristique site, bool isSecret, SitesAdminProvider provider) {
    final TextEditingController pointsController = TextEditingController(text: site.requiredPoints.toString());
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isSecret ? 'Make Secret Site' : 'Make Normal Site'),
          content: isSecret ? TextField(
            controller: pointsController,
            decoration: const InputDecoration(labelText: 'Required Points to Unlock'),
            keyboardType: TextInputType.number,
          ) : const Text('This will remove the point requirement and make the site public. Continue?'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            TextButton(
              onPressed: () {
                final updatedSite = SiteTouristique(
                  id: site.id,
                  name: site.name,
                  wilayaId: site.wilayaId,
                  imagePath: site.imagePath,
                  images: site.images,
                  rating: site.rating,
                  reviewsCount: site.reviewsCount,
                  points: site.points,
                  wilaya: site.wilaya,
                  region: site.region,
                  price: site.price,
                  longitude: site.longitude,
                  latitude: site.latitude,
                  category: site.category,
                  requiredPoints: isSecret ? int.tryParse(pointsController.text) ?? 500 : 0,
                  isSecret: isSecret,
                  yearOfCreation: site.yearOfCreation,
                  description: site.description,
                  architecture: site.architecture,
                  whyVisit: site.whyVisit,
                );
                provider.updateSite(updatedSite);
                Navigator.pop(context);
              },
              child: const Text('Save'),
            )
          ],
        );
      }
    );
  }
}
