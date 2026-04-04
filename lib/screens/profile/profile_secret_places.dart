import 'package:flutter/material.dart';

class ProfileSecretPlacesScreen extends StatelessWidget {
  const ProfileSecretPlacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF7CB342);
    const Color darkTeal = Color(0xFF006D77);
    const String fontFamily = 'Poppins';

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Green Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 60, bottom: 40),
              decoration: const BoxDecoration(
                color: primaryGreen,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 48,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 44,
                      backgroundImage: AssetImage('assets/images/profile.jpg'),
                      backgroundColor: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Paul Martin",
                    style: TextStyle(
                      fontFamily: fontFamily,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Text(
                    "Algiers, Algeria",
                    style: TextStyle(
                      fontFamily: fontFamily,
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 30),
                  // Stats Card
                  Transform.translate(
                    offset: const Offset(0, 30),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 25),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildStatItem(
                            "100",
                            "Points",
                            primaryGreen,
                            darkTeal,
                          ),
                          _buildDivider(),
                          _buildStatItem(
                            "4",
                            "Places\nVisited",
                            primaryGreen,
                            darkTeal,
                          ),
                          _buildDivider(),
                          _buildStatItem(
                            "0",
                            "Secrets\nUnlocked",
                            primaryGreen,
                            darkTeal,
                          ),
                          _buildDivider(),
                          _buildStatItem(
                            "2",
                            "Badges\nEarned",
                            primaryGreen,
                            darkTeal,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 60),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // My Level
                  const Text(
                    "My Level",
                    style: TextStyle(
                      fontFamily: fontFamily,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: darkTeal,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildLevelCard(primaryGreen, darkTeal),

                  const SizedBox(height: 25),
                  // Achievements
                  const Text(
                    "Achievements",
                    style: TextStyle(
                      fontFamily: fontFamily,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: darkTeal,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildAchievementsList(darkTeal),

                  const SizedBox(height: 25),
                  // Account
                  const Text(
                    "Account",
                    style: TextStyle(
                      fontFamily: fontFamily,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: darkTeal,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildSettingsGroup([
                    _buildSettingItem(
                      Icons.person,
                      const Color(0xFFE3F2FD),
                      const Color(0xFF2196F3),
                      "Edit Profile",
                      "Name, photo, bio",
                      darkTeal,
                    ),
                    _buildSettingItem(
                      Icons.notifications,
                      const Color(0xFFFFF3E0),
                      const Color(0xFFFFB300),
                      "Notifications",
                      "New secrets, rewards alerts",
                      darkTeal,
                      showBadge: true,
                    ),
                    _buildSettingItem(
                      Icons.language,
                      const Color(0xFFE0F2F1),
                      const Color(0xFF009688),
                      "Language",
                      "English",
                      darkTeal,
                    ),
                    _buildSettingItem(
                      Icons.lock,
                      const Color(0xFFFFF3E0),
                      const Color(0xFFFFB300),
                      "Privacy & Security",
                      "English",
                      darkTeal,
                    ),
                  ]),

                  const SizedBox(height: 25),
                  // More
                  const Text(
                    "More",
                    style: TextStyle(
                      fontFamily: fontFamily,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: darkTeal,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildSettingsGroup([
                    _buildSettingItem(
                      Icons.help,
                      const Color(0xFFE3F2FD),
                      const Color(0xFF2196F3),
                      "Help & Support",
                      "FAQ, contact us",
                      darkTeal,
                    ),
                    _buildSettingItem(
                      Icons.star,
                      const Color(0xFFFFF3E0),
                      const Color(0xFFFFB300),
                      "Rate Marhaba",
                      "Tell us what you think",
                      darkTeal,
                    ),
                    _buildSettingItem(
                      Icons.logout,
                      const Color(0xFFFFEBEE),
                      const Color(0xFFE53935),
                      "Log Out",
                      "Paul Martin",
                      const Color(0xFFE53935),
                    ),
                  ]),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 4,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: darkTeal,
        unselectedItemColor: darkTeal.withValues(alpha: 0.5),
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(
          fontFamily: fontFamily,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: fontFamily,
          fontSize: 12,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: "Secrets",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.map_outlined), label: "Map"),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_giftcard),
            label: "Rewards",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    String value,
    String label,
    Color valueColor,
    Color labelColor,
  ) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: valueColor,
            decoration: value == "100" ? TextDecoration.underline : null,
          ),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: labelColor,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(height: 35, width: 1.5, color: Colors.grey.shade200);
  }

  Widget _buildLevelCard(Color primaryGreen, Color tealColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.travel_explore,
                  color: Colors.grey,
                  size: 28,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Explorer",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: tealColor,
                      ),
                    ),
                    const Text(
                      "Level 2 • 100 pts",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFCDD2), // Pinkish bg
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "40%",
                  style: TextStyle(
                    color: Color(0xFF7CB342),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Next: Adventurer",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: primaryGreen,
                ),
              ),
              const Text(
                "100 / 350 pts",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Stack(
            alignment: Alignment.centerLeft,
            children: [
              Container(
                height: 10,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              FractionallySizedBox(
                widthFactor: 0.4,
                child: Container(
                  height: 10,
                  decoration: BoxDecoration(
                    color: primaryGreen,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              Positioned(
                left: 100, // Roughly 40%
                child: Container(
                  height: 18,
                  width: 18,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 4),
                    ],
                  ),
                  child: Center(
                    child: Container(
                      height: 8,
                      width: 8,
                      decoration: BoxDecoration(
                        color: primaryGreen,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsList(Color tealColor) {
    return SizedBox(
      height: 110,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildAchievementItem("First Steps", Icons.map, true, tealColor),
          _buildAchievementItem(
            "Heritage Explorer",
            Icons.account_balance,
            true,
            tealColor,
          ),
          _buildAchievementItem(
            "Off the Beaten Path",
            Icons.terrain,
            false,
            tealColor,
          ),
          _buildAchievementItem(
            "Night Wanderer",
            Icons.nightlight_round,
            false,
            tealColor,
          ),
          _buildAchievementItem(
            "Local Friend",
            Icons.handshake,
            false,
            tealColor,
          ),
          _buildAchievementItem(
            "Legend of Marhaba",
            Icons.emoji_events,
            false,
            tealColor,
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementItem(
    String label,
    IconData icon,
    bool unlocked,
    Color tealColor,
  ) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        color: unlocked
            ? Colors.white
            : Colors.grey.shade200.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(18),
        boxShadow: unlocked
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ]
            : [],
      ),
      child: Opacity(
        opacity: unlocked ? 1.0 : 0.4,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: unlocked ? Colors.orange : Colors.grey, size: 32),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: unlocked ? tealColor : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsGroup(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSettingItem(
    IconData icon,
    Color bgColor,
    Color iconColor,
    String title,
    String subtitle,
    Color color, {
    bool showBadge = false,
  }) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          subtitle: Text(
            subtitle,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showBadge)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFCDD2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    "On",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
        if (title != "Privacy & Security" && title != "Log Out")
          Padding(
            padding: const EdgeInsets.only(left: 70),
            child: Divider(height: 1, color: Colors.grey.shade50),
          ),
      ],
    );
  }
}
