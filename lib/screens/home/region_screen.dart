import 'package:flutter/material.dart';
import '../../models/wilaya.dart';
import '../favorites/favorites_screen.dart';
import 'wilaya_screen.dart';

class RegionScreen extends StatelessWidget {
  final String regionName;

  const RegionScreen({super.key, required this.regionName});

  @override
  Widget build(BuildContext context) {
    // Mock data for Wilayas based on the region
    final List<Wilaya> wilayas = _getWilayasForRegion(regionName);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header (same as HomeScreen for consistency, or as per the image)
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
          // Region Selector / Title bar from image
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite_border, color: Color(0xFF006D77)),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const FavoritesScreen()),
                    );
                  },
                ),
                Text(
                  regionName.toUpperCase().split('').join(' '),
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
          // Wilayas List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: wilayas.length,
              itemBuilder: (context, index) {
                return _buildWilayaCard(context, wilayas[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWilayaCard(BuildContext context, Wilaya wilaya) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WilayaScreen(
              wilayaName: wilaya.name,
              wilayaId: wilaya.id,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        height: 180,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          image: DecorationImage(
            image: AssetImage(wilaya.imagePath),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.3),
              BlendMode.darken,
            ),
          ),
        ),
        child: Center(
          child: Text(
            wilaya.name.toUpperCase().split('').join(' '),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 4,
            ),
          ),
        ),
      ),
    );
  }

  List<Wilaya> _getWilayasForRegion(String region) {
    switch (region.toLowerCase()) {
      case 'north':
        return [
          Wilaya(id: '1', name: 'ALGIERS', regionId: 'north', imagePath: 'assets/images/algiers.jpg', arabicName: 'الجزائر'),
          Wilaya(id: '2', name: 'TIPAZA', regionId: 'north', imagePath: 'assets/images/TIPAZA/MauretaniaMausoleum/mauretania1.jpg', arabicName: 'تيبازة'),
          Wilaya(id: '3', name: 'JIJEL', regionId: 'north', imagePath: 'assets/images/jijel.jpg', arabicName: 'جيجل'),
          Wilaya(id: '4', name: 'BEJAIA', regionId: 'north', imagePath: 'assets/images/bejaia.jpg', arabicName: 'بجاية'),
        ];
      case 'south':
        return [
          Wilaya(id: '5', name: 'GHARDAIA', regionId: 'south', imagePath: 'assets/images/ghardaia/wahhatAlNakheel/waha1.jpg', arabicName: ' غرداية'),
          Wilaya(id: '6', name: 'TAMANRASSET', regionId: 'south', imagePath: 'assets/images/tamnrasset/hoggar/hog1.jpg', arabicName: 'تمنراست'),
          Wilaya(id: '7', name: 'TIMIMOUN', regionId: 'south', imagePath: 'assets/images/timimmoun/kasrAghlad/kasr1.jpg', arabicName: 'أدرار'),
          Wilaya(id: '8', name: 'BASHAR', regionId: 'south', imagePath: 'assets/images/beshar/taghit/bechar15.jpg', arabicName: 'بشار'),
        ];
      case 'east':
        return [
          Wilaya(id: '9', name: 'CONSTANTINE', regionId: 'east', imagePath: 'assets/images/constontine/sidiMsid/msid1.jpg', arabicName: 'قسنطينة'),
          Wilaya(id: '10', name: 'ANNABA', regionId: 'east', imagePath: 'assets/images/annaba/corniche/cornich2.jpg', arabicName: 'عنابة'),
          Wilaya(id: '11', name: 'SETIF', regionId: 'east', imagePath: 'assets/images/setif/amusementPark/amusement2.jpg', arabicName: 'سطيف'),
          Wilaya(id: '12', name: 'BATNA', regionId: 'east', imagePath: 'assets/images/batna/Medracen/medracen1.jpg', arabicName: 'باتنة'),
        ];
      case 'west':
        return [
          Wilaya(id: '13', name: 'ORAN', regionId: 'west', imagePath: 'assets/images/oran/santaCruz/santa1.jpg', arabicName: 'وهران'),
          Wilaya(id: '14', name: 'TLEMCEN', regionId: 'west', imagePath: 'assets/images/tlemcen.jpg', arabicName: 'تلمسان'),
          Wilaya(id: '15', name: 'MOSTAGHANEM', regionId: 'west', imagePath: 'assets/images/mosta/mostaland/mosta1.jpg', arabicName: 'مستغانم'),
          Wilaya(id: '16', name: 'SIDI BELABAS', regionId: 'west', imagePath: 'assets/images/sidiBelabbas/placePremierNvmbr/nvmbr1.jpg', arabicName: 'سيدي بلعباس'),
        ];
      default:
        return [];
    }
  }
}
