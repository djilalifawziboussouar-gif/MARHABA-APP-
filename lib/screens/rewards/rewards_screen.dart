import 'package:flutter/material.dart';
import '../favorites/favorites_screen.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // FIXED HEADER PART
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
          // FIXED SUB-HEADER (REWARDS title)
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
                  "R E W A R D S",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF006D77),
                    letterSpacing: 2,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.notifications_none, color: Color(0xFF006D77), size: 28),
                  onPressed: () {},
                ),
              ],
            ),
          ),

          // SCROLLABLE CONTENT
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Points Progress Card
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: const [
                                Text(
                                  "100",
                                  style: TextStyle(
                                    fontSize: 44,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFFBC02D),
                                  ),
                                ),
                                SizedBox(width: 5),
                                Text(
                                  "pts",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFFBC02D),
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: const [
                                  Icon(Icons.emoji_events_outlined, size: 16, color: Colors.grey),
                                  SizedBox(width: 4),
                                  Text("Level 2", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, fontSize: 12)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Text(
                          "Explorer Level",
                          style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500, fontSize: 14),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text("Progress to Level 3", style: TextStyle(color: Color(0xFF006D77), fontSize: 12, fontWeight: FontWeight.bold)),
                            Text("100 / 350 pts", style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w500)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        // Progress Bar
                        Stack(
                          alignment: Alignment.centerLeft,
                          children: [
                            Container(
                              height: 10,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            FractionallySizedBox(
                              widthFactor: 100 / 350,
                              child: Container(
                                height: 10,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF7CB342),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                            ),
                            // Slider Thumb
                            LayoutBuilder(
                              builder: (context, constraints) {
                                double pos = (100 / 350) * constraints.maxWidth;
                                return Positioned(
                                  left: pos - 10,
                                  child: Container(
                                    height: 20,
                                    width: 20,
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                                    ),
                                    child: Center(
                                      child: Container(
                                        height: 10,
                                        width: 10,
                                        decoration: const BoxDecoration(
                                          color: Color(0xFF7CB342),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: const [
                            Text("250 more points to unlock ", style: TextStyle(color: Colors.grey, fontSize: 12)),
                            Text("Secret Spots", style: TextStyle(color: Color(0xFF006D77), fontWeight: FontWeight.bold, fontSize: 12)),
                            SizedBox(width: 4),
                            Icon(Icons.lock, size: 14, color: Colors.amber),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Next Unlock Section
                  _buildSectionHeader("Next Unlock"),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: const Color(0xFF386641), // Deep Forest Green
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 55,
                          width: 55,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFBC02D),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Icon(Icons.lock_outline, color: Color(0xFF386641), size: 32),
                        ),
                        const SizedBox(width: 15),
                        const Expanded(
                          child: Text(
                            "Secret spot - Never visited before",
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: const [
                            Text("100", style: TextStyle(color: Color(0xFFFBC02D), fontWeight: FontWeight.bold, fontSize: 26)),
                            Text("pts needed", style: TextStyle(color: Color(0xFFFBC02D), fontSize: 10)),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Recent Visits Section
                  _buildSectionHeaderWithAction("Recent Visits", "See all"),
                  _buildVisitRow("Casbah of Algiers", "Today - 2 hrs ago", "+50pts", Icons.account_balance_outlined),
                  _buildVisitRow("Thaggarte", "Yesterday", "+50pts", Icons.home_outlined),

                  // My Badges Section
                  _buildSectionHeaderWithAction("My Badges", "View all"),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 3,
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.8,
                    children: [
                      _buildBadgeItem("First Steps", "earned", Icons.map_outlined, true),
                      _buildBadgeItem("Heritage Explorer", "earned", Icons.account_balance_outlined, true),
                      _buildBadgeItem("Off the Beaten\nPath", "250 pts", Icons.terrain_outlined, false),
                      _buildBadgeItem("Night Wanderer", "400 pts", Icons.nights_stay_outlined, false),
                      _buildBadgeItem("Local Friend", "500 pts", Icons.people_outline, false),
                      _buildBadgeItem("Legend of\nMarhaba", "1000 pts", Icons.emoji_events_outlined, false),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 25, 20, 10),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF006D77),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeaderWithAction(String title, String action) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 25, 20, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF006D77),
            ),
          ),
          Text(
            action,
            style: const TextStyle(color: Colors.grey, fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildVisitRow(String title, String subtitle, String pts, IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: const Color(0xFF006D77), size: 24),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF006D77), fontSize: 15)),
                Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(pts, style: const TextStyle(color: Color(0xFFFBC02D), fontWeight: FontWeight.bold, fontSize: 15)),
              Row(
                children: const [
                  Icon(Icons.check, size: 12, color: Color(0xFF006D77)),
                  SizedBox(width: 2),
                  Text("Verified", style: TextStyle(color: Color(0xFF006D77), fontSize: 10, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBadgeItem(String name, String footer, IconData icon, bool earned) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  shape: BoxShape.circle,
                ),
                child: Opacity(
                  opacity: earned ? 1.0 : 0.2,
                  child: Icon(icon, color: const Color(0xFF006D77), size: 30),
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: Icon(
                  earned ? Icons.stars : Icons.lock,
                  color: earned ? const Color(0xFFFBC02D) : Colors.grey[300],
                  size: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            name,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 10,
              color: earned ? const Color(0xFF006D77) : Colors.grey[300],
            ),
          ),
          const SizedBox(height: 5),
          Text(
            footer,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 10,
              color: earned ? const Color(0xFF7CB342) : Colors.grey[200],
            ),
          ),
        ],
      ),
    );
  }
}
