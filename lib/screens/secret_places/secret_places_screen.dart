import 'package:flutter/material.dart';
import 'dart:ui';
import '../favorites/favorites_screen.dart';

class SecretPlacesScreen extends StatelessWidget {
  const SecretPlacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> secrets = [
      {'points': 150, 'image': 'assets/images/SecretPlace/OuedRmila/secret14.jpg'},
      {'points': 200, 'image': 'assets/images/SecretPlace/AzrouIflane/secret1.jpg'},
      {'points': 250, 'image': 'assets/images/SecretPlace/CascadeDeLaalam/secret4.jpg'},
      {'points': 300, 'image': 'assets/images/SecretPlace/HammamGuergour/secret6.jpg'},
      {'points': 350, 'image': 'assets/images/SecretPlace/PlageElBridj/secret17.jpg'},
      {'points': 400, 'image': 'assets/images/SecretPlace/OuadTazawen/secret11.jpg'},
    ];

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
          // Sub-header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite_border, color: Color(0xFF006D77), size: 28),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const FavoritesScreen()),
                    );
                  },
                ),
                const Text(
                  "S E C R E T S",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF006D77),
                    letterSpacing: 2,
                  ),
                ),
                const Icon(Icons.notifications_none, color: Color(0xFF006D77), size: 28),
              ],
            ),
          ),
          // Secrets List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: secrets.length + 1, // +1 for the footer
              itemBuilder: (context, index) {
                if (index == secrets.length) {
                  return _buildHowToEarnSection();
                }
                return _buildSecretCard(secrets[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecretCard(Map<String, dynamic> secret) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Blurred Image Background
            Positioned.fill(
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                child: Image.asset(
                  secret['image'],
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // Dark Overlay
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.4),
              ),
            ),
            // Points tag at the top center
            Positioned(
              top: 10,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    "${secret['points']} pts",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            // Center Content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.lock_outline, color: Colors.white, size: 40),
                  const SizedBox(height: 8),
                  const Text(
                    "Secret Destination",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Unlock this place with ${secret['points']} points",
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHowToEarnSection() {
    return Container(
      margin: const EdgeInsets.only(bottom: 30, top: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF7CB342), width: 2),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: const [
          Text(
            "How to earn points",
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF006D77),
              letterSpacing: 1.5,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "Earn points by exploring Algeria with MARHABA.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF006D77),
              fontSize: 14,
            ),
          ),
          Text(
            "The more places you discover, the more points you earn.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF006D77),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
