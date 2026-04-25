import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/admin/reviews_admin_provider.dart';

class ModerateReviewsScreen extends StatelessWidget {
  const ModerateReviewsScreen({super.key});

  void _showEditDialog(BuildContext context, ReviewsAdminProvider provider, String reviewId, String currentComment) {
    final TextEditingController controller = TextEditingController(text: currentComment);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Review Comment'),
        content: TextField(
          controller: controller,
          maxLines: 4,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              provider.updateReviewContent(reviewId, controller.text.trim());
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Moderate Reviews', style: TextStyle(fontFamily: 'Poppins')),
        backgroundColor: const Color(0xFF006D77),
        foregroundColor: Colors.white,
      ),
      body: Consumer<ReviewsAdminProvider>(
        builder: (context, provider, child) {
          if (provider.reviews.isEmpty) {
            return const Center(child: Text("No reviews found."));
          }
          return ListView.builder(
            itemCount: provider.reviews.length,
            itemBuilder: (context, index) {
              final review = provider.reviews[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(review.userName, style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Poppins')),
                          Text(review.status.toUpperCase(), style: TextStyle(
                            color: review.status == 'approved' ? Colors.green : (review.status == 'rejected' ? Colors.red : Colors.orange),
                            fontWeight: FontWeight.bold,
                          )),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(review.comment),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {
                              _showEditDialog(context, provider, review.id, review.comment);
                            },
                            child: const Text('Edit', style: TextStyle(color: Colors.blue)),
                          ),
                          TextButton(
                            onPressed: () => provider.updateReviewStatus(review.id, 'approved'),
                            child: const Text('Approve', style: TextStyle(color: Colors.green)),
                          ),
                          TextButton(
                            onPressed: () => provider.updateReviewStatus(review.id, 'rejected'),
                            child: const Text('Reject', style: TextStyle(color: Colors.orange)),
                          ),
                          TextButton(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (_) => AlertDialog(
                                  title: const Text('Delete Review?'),
                                  actions: [
                                    TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                                    TextButton(
                                      onPressed: () {
                                        provider.deleteReview(review.id);
                                        Navigator.pop(context);
                                      },
                                      child: const Text('Delete', style: TextStyle(color: Colors.red)),
                                    ),
                                  ],
                                ),
                              );
                            },
                            child: const Text('Delete', style: TextStyle(color: Colors.red)),
                          ),
                        ],
                      )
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
}
