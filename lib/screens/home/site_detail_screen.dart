import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/site_touristique.dart';
import '../../widgets/app_header.dart';
import '../../widgets/review_section.dart';
import '../../widgets/site_chatbot.dart';
import '../../providers/review_provider.dart';
import '../favorites/favorites_screen.dart';

class SiteDetailScreen extends StatefulWidget {
  final SiteTouristique site;

  const SiteDetailScreen({super.key, required this.site});

  @override
  State<SiteDetailScreen> createState() => _SiteDetailScreenState();
}

class _SiteDetailScreenState extends State<SiteDetailScreen> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ReviewProvider(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            // 1. FIXED GREEN HEADER
            const AppHeader(),

            // 2. FIXED SITE TITLE BAR (Favorite, Name, Notification)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.favorite_border,
                      color: Color(0xFF006D77),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const FavoritesScreen(),
                        ),
                      );
                    },
                  ),
                  Expanded(
                    child: Text(
                      widget.site.name,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF006D77),
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  const Icon(Icons.notifications_none, color: Color(0xFF006D77)),
                ],
              ),
            ),

            // 3. THE REST IS SCROLLABLE
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // IMAGE SWIPER PART
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: SizedBox(
                          height: 250,
                          child: PageView.builder(
                            controller: _pageController,
                            itemCount: widget.site.images.isNotEmpty
                                ? widget.site.images.length
                                : 1,
                            itemBuilder: (context, index) {
                              final image = widget.site.images.isNotEmpty
                                  ? widget.site.images[index]
                                  : widget.site.imagePath;
                              return Image.asset(image, fit: BoxFit.cover);
                            },
                          ),
                        ),
                      ),
                    ),

                    // Swiper hint
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.arrow_left, color: Colors.grey, size: 16),
                          Text(
                            " swipe to explore more photos ",
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                          Icon(Icons.arrow_right, color: Colors.grey, size: 16),
                        ],
                      ),
                    ),

                    const Divider(thickness: 1),

                    // Details Table
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: Column(
                        children: [
                          _buildDetailRow("Name", widget.site.name),
                          _buildDetailRow("Wilaya", widget.site.wilaya),
                          _buildDetailRow("Region", widget.site.region),
                          _buildDetailRow("Price", widget.site.price),
                          _buildDetailRow("Longitude", widget.site.longitude),
                          _buildDetailRow("Latitude", widget.site.latitude),
                          _buildDetailRow("Category", widget.site.category),
                          _buildDetailRow(
                            "Required Points",
                            "${widget.site.requiredPoints}",
                          ),
                          _buildDetailRow(
                            "Is Secret",
                            widget.site.isSecret ? "Yes" : "No",
                          ),
                          _buildDetailRow(
                            "Year of Creation",
                            widget.site.yearOfCreation,
                          ),
                        ],
                      ),
                    ),

                    // Rating
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 20),
                          const SizedBox(width: 5),
                          Text(
                            "${widget.site.rating} (${widget.site.reviewsCount} reviews)",
                            style: const TextStyle(
                              color: Colors.blueGrey,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Description Section
                    _buildSectionTitle("D E S C R I P T I O N"),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: Text(
                        widget.site.description,
                        style: const TextStyle(
                          color: Color(0xFF006D77),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ),

                    // Architecture Section
                    _buildSectionTitle(
                      "A r c h i t e c t u r e  &  M e a n i n g",
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: Text(
                        widget.site.architecture,
                        style: const TextStyle(
                          color: Color(0xFF006D77),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ),

                    // Why Visit Section
                    _buildSectionTitle("W h y  V i s i t"),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: Text(
                        widget.site.whyVisit,
                        style: const TextStyle(
                          color: Color(0xFF006D77),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ),

                    // Review Section
                    ReviewSection(
                      siteId: widget.site.id,
                      siteName: widget.site.name,
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: Builder(
          builder: (ctx) => FloatingActionButton(
            backgroundColor: const Color(0xFFC4A454),
            elevation: 4,
            child: const Icon(Icons.chat, color: Colors.white),
            onPressed: () {
              showModalBottomSheet(
                context: ctx,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => SiteChatbot(site: widget.site),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label: ",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF006D77),
              fontSize: 13,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Color(0xFF006D77), fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      alignment: Alignment.center,
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Color(0xFF006D77),
          letterSpacing: 2,
        ),
      ),
    );
  }
}
