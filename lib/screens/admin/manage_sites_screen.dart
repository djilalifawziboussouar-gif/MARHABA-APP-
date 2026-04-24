// lib/screens/admin/manage_sites_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/site_touristique.dart';
import '../../providers/site_provider.dart';

class ManageSitesScreen extends StatefulWidget {
  const ManageSitesScreen({super.key});

  @override
  State<ManageSitesScreen> createState() => _ManageSitesScreenState();
}

class _ManageSitesScreenState extends State<ManageSitesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SiteProvider>().fetchAllSites();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gérer les Sites'),
        backgroundColor: const Color(0xFF006D77),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showSiteDialog(context),
        backgroundColor: const Color(0xFFC4A454),
        child: const Icon(Icons.add),
      ),
      body: Consumer<SiteProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: provider.sites.length,
            itemBuilder: (context, index) {
              SiteTouristique site = provider.sites[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: Image.asset(
                    site.imagePath,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                  title: Text(site.name),
                  subtitle: Text('${site.wilaya} - ${site.points} pts'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => _showSiteDialog(context, site: site),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _confirmDelete(context, site),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _confirmDelete(BuildContext context, SiteTouristique site) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Supprimer Site'),
        content: Text('Voulez-vous vraiment supprimer ${site.name} ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await context.read<SiteProvider>().deleteSite(site.id);
            },
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }

  void _showSiteDialog(BuildContext context, {SiteTouristique? site}) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(site == null ? 'Ajouter Site' : 'Modifier Site'),
        content: const Text('Formulaire de site à implémenter ici'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Sauvegarder'),
          ),
        ],
      ),
    );
  }
}
