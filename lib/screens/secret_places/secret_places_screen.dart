import 'dart:ui';
import 'package:flutter/material.dart';

class SecretPlacesScreen extends StatelessWidget {
  const SecretPlacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> secrets = [
      {'points': 150, 'image': 'assets/images/north.jpg'},
      {'points': 200, 'image': 'assets/images/South.jpg'},
      {'points': 250, 'image': 'assets/images/east.jpg'},
      {'points': 300, 'image': 'assets/images/west.jpg'},
      {'points': 350, 'image': 'assets/images/north.jpg'},
      {'points': 400, 'image': 'assets/images/South.jpg'},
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
              children: const [
                Icon(Icons.favorite_border, color: Color(0xFF006D77), size: 28),
                Text(
                  "Secrets",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF006D77),
                    letterSpacing: 2,
                  ),
                ),
                Icon(Icons.notifications_none, color: Color(0xFF006D77), size: 28),
              ],
            ),
          ),

          // Secrets List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: secrets.length + 1,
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.asset(
                secret['image'],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(color: Colors.grey[300]);
                },
              ),
            ),
            // Blur Effect
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 3.0, sigmaY: 3.0),
                child: Container(
                  color: Colors.black.withOpacity(0.35),
                ),
              ),
            ),
            // Points badge
            Positioned(
              top: 10,
              right: 15,
              child: Row(
                children: [
                  const Icon(Icons.star, color: Colors.yellow, size: 16),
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
            // Center content
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.lock_outline, color: Colors.white, size: 40),
                  const SizedBox(height: 8),
                  const Text(
                    "Secret Destination",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Unlock this place with ${secret['points']} points",
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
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
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF7CB342), width: 2),
        borderRadius: BorderRadius.circular(20),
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
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Earn points by exploring Algeria with MARHABA. The more places you discover, the more points you earn.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF006D77),
            ),
          ),
        ],
      ),
    );
  }
}
