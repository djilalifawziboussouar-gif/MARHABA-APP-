import 'package:flutter/material.dart';
import '../../models/site_touristique.dart';
import '../../widgets/favorite_button.dart';
import 'site_detail_screen.dart';

class WilayaScreen extends StatelessWidget {
  final String wilayaName;
  final String wilayaId;

  const WilayaScreen({super.key, required this.wilayaName, required this.wilayaId});

  @override
  Widget build(BuildContext context) {
    final List<SiteTouristique> sites = _getSitesForWilaya(wilayaId);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
            decoration: const BoxDecoration(
              color: Color(0xFF7CB342), // Light Green
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Hi, Paul",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Row(
                      children: const [
                        Icon(Icons.stars, color: Colors.yellow, size: 20),
                        SizedBox(width: 4),
                        Text(
                          "100 points",
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const Icon(Icons.list, color: Colors.white, size: 36),
              ],
            ),
          ),
          // Sub-header (Wilaya name)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite_border, color: Color(0xFF006D77)),
                  onPressed: () {},
                ),
                Text(
                  wilayaName.toUpperCase().split('').join(' '),
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF006D77),
                    letterSpacing: 2,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.notifications_none, color: Color(0xFF006D77)),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          // Sites List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: sites.length,
              itemBuilder: (context, index) {
                return _buildSiteCard(context, sites[index]);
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
              color: Colors.black.withOpacity(0.1),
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
                    Colors.black.withOpacity(0.3),
                    BlendMode.darken,
                  ),
                ),
              ),
              child: Center(
                child: Text(
                  site.name.toUpperCase().split('').join(' '),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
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
                  Row(
                    children: [
                      const Icon(Icons.stars, color: Colors.yellow, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        "${site.points} points+",
                        style: const TextStyle(color: Colors.yellow, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.yellow, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        "${site.rating}",
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ],
                  ),
                  FavoriteButton(site: site, color: Colors.white, size: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<SiteTouristique> _getSitesForWilaya(String wilayaId) {
    if (wilayaId == '1') { // Algiers
      return [
        SiteTouristique(
          id: 's1',
          name: 'Maqam Echahid',
          wilayaId: '1',
          imagePath: 'assets/images/maqam.jpg',
          images: ['assets/images/algiers/MaqamEchahid/maqam1.jpg', 'assets/images/algiers/MaqamEchahid/maqam2.jpg', 'assets/images/algiers/MaqamEchahid/maqam3.jpg', 'assets/images/algiers/MaqamEchahid/maqam4.jpg'],
          rating: 4.8,
          reviewsCount: 2341,
          points: 70,
          wilaya: 'Algiers.',
          region: 'North Algeria.',
          price: 'Free (0 DZD).',
          longitude: '3.0556 (approximate).',
          latitude: '36.7441.',
          category: 'Historical Monument',
          requiredPoints: 0,
          isSecret: false,
          yearOfCreation: '1982',
          description: 'The Martyrs\' Memorial (Maqam Echahid) is an iconic monument located in Algiers, built in honor of the fighters who fell during the Algerian War of Independence. Inaugurated in 1982 on the occasion of the 20th anniversary of independence, it symbolizes the struggle of the Algerian people against French colonization and remains a major visual landmark of the capital.',
          architecture: 'Three monumental concrete palm leaves rise and meet at the top, sheltering an eternal flame. Each pillar symbolizes the past, present, and future of the Algerian people.',
          whyVisit: 'Panoramic views of Algiers. \nStrong historical and emotional significance. \nPeaceful memorial space.',
        ),
        SiteTouristique(
          id: 's2',
          name: 'Hamma Garden',
          wilayaId: '1',
          imagePath: 'assets/images/hamma.jpg',
          images: ['assets/images/algiers/HammaGarden/hamma1.jpg', 'assets/images/algiers/HammaGarden/hamma2.jpg', 'assets/images/algiers/HammaGarden/hamma3.jpg', 'assets/images/algiers/HammaGarden/hamma4.jpg'],
          rating: 4.8,
          reviewsCount: 1520,
          points: 50,
          wilaya: 'Algiers',
          region: 'North Algeria',
          price: ' Free (0 DZD).',
          longitude: ' 3.0667 (approximate).',
          latitude: ' 36.7425.',
          category: 'Botanical Garden',
          requiredPoints: 0,
          isSecret: false,
          yearOfCreation: '1832',
          description: 'The Hamma Garden (Jardin d’Essai du Hamma) is a historic botanical garden located in Algiers. Established in 1832, it is one of the oldest and most important green spaces in the country. The garden plays a major role in preserving plant biodiversity and offers visitors a peaceful escape in the heart of the capital.',
          architecture: 'The garden combines French-style geometric layouts with English-style natural landscapes, featuring wide paths, fountains, and rare plant species from around the world. This design reflects harmony between nature, science, and relaxation.',
          whyVisit: 'Rich botanical diversity and shaded walkways. \nCalm and refreshing atmosphere in the city. \nIdeal space for walks, photography, and relaxation.',
        ),
        SiteTouristique(
          id: 's3',
          name: 'Casbah',
          wilayaId: '1',
          imagePath: 'assets/images/casbah.jpg',
          images: ['assets/images/casbah.jpg', 'assets/images/casbah1.jpg', 'assets/images/casbah2.jpg', 'assets/images/casbah3.jpg'],
          rating: 4.8,
          reviewsCount: 3100,
          points: 50,
          wilaya: 'Algiers',
          region: 'North Algeria',
          price: 'Free',
          longitude: '3.0600',
          latitude: '36.7847',
          category: 'World Heritage Site',
          requiredPoints: 0,
          isSecret: false,
          yearOfCreation: '1516',
          description: 'The Casbah of Algiers is a unique kind of medina, or Islamic city. It is one of the most beautiful maritime sites in the Mediterranean.',
          architecture: 'Narrow streets, traditional houses, and ottoman style mosques and palaces.',
          whyVisit: 'Historical walk, traditional food, and stunning Mediterranean views.',
        ),
        SiteTouristique(
          id: 's4',
          name: 'Notre Dame d\'Afrique',
          wilayaId: '1',
          imagePath: 'assets/images/notre_dame.jpg',
          images: ['assets/images/notre_dame.jpg', 'assets/images/notre_dame1.jpg', 'assets/images/notre_dame2.jpg', 'assets/images/notre_dame3.jpg'],
          rating: 4.7,
          reviewsCount: 1800,
          points: 40,
          wilaya: 'Algiers',
          region: 'North Algeria',
          price: 'Free',
          longitude: '3.0425',
          latitude: '36.8000',
          category: 'Religious Site',
          requiredPoints: 0,
          isSecret: false,
          yearOfCreation: '1872',
          description: 'A Neo-Byzantine basilica overlooking the bay of Algiers.',
          architecture: 'Neo-Byzantine style with blue domes and intricate mosaics.',
          whyVisit: 'Peaceful atmosphere and the best sunset view in Algiers.',
        ),
      ];
    }
    // Default fallback for other wilayas with updated constructor
    return [
      SiteTouristique(
        id: 'default',
        name: 'Tourist Site',
        wilayaId: wilayaId,
        imagePath: 'assets/images/placeholder.jpg',
        images: ['assets/images/placeholder.jpg', 'assets/images/placeholder.jpg', 'assets/images/placeholder.jpg', 'assets/images/placeholder.jpg'],
        rating: 4.5,
        reviewsCount: 100,
        points: 30,
        wilaya: 'Unknown',
        region: 'Algeria',
        price: 'Free',
        longitude: '0.0',
        latitude: '0.0',
        category: 'Landmark',
        requiredPoints: 0,
        isSecret: false,
        yearOfCreation: 'N/A',
        description: 'A beautiful tourist site waiting to be explored.',
        architecture: 'Traditional architectural style.',
        whyVisit: 'Great views and historical importance.',
      )
    ];
  }
}
