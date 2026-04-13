import 'package:flutter/material.dart';
import '../../models/site_touristique.dart';
import '../../widgets/app_header.dart';
import '../favorites/favorites_screen.dart';

class SiteDetailScreen extends StatefulWidget {
  final SiteTouristique site;

  const SiteDetailScreen({super.key, required this.site});

  @override
  State<SiteDetailScreen> createState() => _SiteDetailScreenState();
}

class _SiteDetailScreenState extends State<SiteDetailScreen> {
  final TextEditingController _chatController = TextEditingController();
  final TextEditingController _commentController = TextEditingController();
  final PageController _pageController = PageController();
  int _userRating = 0;

  @override
  void dispose() {
    _pageController.dispose();
    _chatController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          const AppHeader(),

          // FIXED SITE TITLE PART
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

          // FIXED IMAGE SWIPER PART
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

          // FIXED Swiper hint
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

          // SCROLLABLE DETAILS AND DESCRIPTION
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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

                  // Chatbot Input
                  Container(
                    margin: const EdgeInsets.all(20),
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.chat_bubble_outline,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _chatController,
                            decoration: const InputDecoration(
                              hintText: "Ask about this place...",
                              border: InputBorder.none,
                              hintStyle: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.send,
                            color: Color(0xFF006D77),
                          ),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),

                  // Review Section
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text(
                              "Leave a review: ",
                              style: TextStyle(color: Colors.grey),
                            ),
                            ...List.generate(5, (index) {
                              return GestureDetector(
                                onTap: () =>
                                    setState(() => _userRating = index + 1),
                                child: Icon(
                                  index < _userRating
                                      ? Icons.star
                                      : Icons.star_border,
                                  color: Colors.amber,
                                  size: 20,
                                ),
                              );
                            }),
                          ],
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _commentController,
                          maxLines: 4,
                          decoration: InputDecoration(
                            hintText: "Write your comment here...",
                            filled: true,
                            fillColor: Colors.grey[50],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.grey[300]!),
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        Center(
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF7CB342),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 40,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              "Submit",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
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
