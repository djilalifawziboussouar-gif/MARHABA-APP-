import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/site_touristique.dart';
import '../../providers/site_provider.dart';
import '../../utils/responsive_utils.dart';
import '../../widgets/app_header.dart';
import '../../widgets/favorite_button.dart';
import '../favorites/favorites_screen.dart';
import 'site_detail_screen.dart';

class WilayaScreen extends StatefulWidget {
  final String wilayaName;
  final String wilayaId;

  const WilayaScreen({super.key, required this.wilayaName, required this.wilayaId});

  @override
  State<WilayaScreen> createState() => _WilayaScreenState();
}

class _WilayaScreenState extends State<WilayaScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SiteProvider>().fetchSitesByWilaya(widget.wilayaId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          const AppHeader(),
          // Sub-header (Wilaya name)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 15),
            child: ResponsiveTitleBar(
              title: widget.wilayaName.toUpperCase(),
              leading: IconButton(
                icon: const Icon(Icons.favorite_border, color: Color(0xFF006D77)),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const FavoritesScreen()),
                  );
                },
              ),
              trailing: IconButton(
                icon: const Icon(Icons.notifications_none, color: Color(0xFF006D77)),
                onPressed: () {},
              ),
            ),
          ),
          // Sites List
          Expanded(
            child: Consumer<SiteProvider>(
              builder: (context, siteProvider, child) {
                if (siteProvider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                final sites = siteProvider.sites;
                
                if (sites.isEmpty) {
                  return const Center(child: Text('Aucun site trouvé pour cette wilaya'));
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: sites.length,
                  itemBuilder: (context, index) {
                    return _buildSiteCard(context, sites[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSiteCard(BuildContext context, SiteTouristique site) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SiteDetailScreen(site: site),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            // Image and Title part
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
                image: DecorationImage(
                  image: AssetImage(site.imagePath),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withValues(alpha: 0.3),
                    BlendMode.darken,
                  ),
                ),
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: SafeText(
                    site.name.toUpperCase(),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ),
            ),
            // Info bar part
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              decoration: const BoxDecoration(
                color: Color(0xFF006D77), // Dark Teal
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Points — Flexible so it shrinks if needed
                  Flexible(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.stars, color: Colors.yellow, size: 18),
                        const SizedBox(width: 4),
                        Flexible(
                          child: SafeText(
                            "${site.points} pts+",
                            style: const TextStyle(
                              color: Colors.yellow,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                            maxLines: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Rating
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: Colors.yellow, size: 18),
                      const SizedBox(width: 4),
                      SafeText(
                        "${site.rating}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                        maxLines: 1,
                      ),
                    ],
                  ),
                  FavoriteButton(site: site, color: Colors.white, size: 22),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

