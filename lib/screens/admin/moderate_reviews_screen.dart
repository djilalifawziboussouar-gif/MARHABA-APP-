// lib/screens/admin/moderate_reviews_screen.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ModerateReviewsScreen extends StatelessWidget {
  const ModerateReviewsScreen({super.key});

  Future<void> _updateReviewStatus(String reviewId, String status) async {
    try {
      await FirebaseFirestore.instance
          .collection('reviews')
          .doc(reviewId)
          .update({'status': status});
    } catch (e) {
      debugPrint("Error updating review: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modérer les Avis'),
        backgroundColor: const Color(0xFF006D77),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('reviews')
            .where('status', isEqualTo: 'pending')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Erreur: ${snapshot.error}'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data?.docs ?? [];
          if (docs.isEmpty) {
            return const Center(child: Text('Aucun avis en attente'));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              var doc = docs[index];
              var review = doc.data() as Map<String, dynamic>;
              String reviewId = doc.id;

              return Card(
                margin: const EdgeInsets.all(10),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Utilisateur: ${review['userName'] ?? 'Anonyme'}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text('Note: ${review['rating'] ?? 0} / 5'),
                      Text('Commentaire: ${review['comment'] ?? ''}'),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () => _updateReviewStatus(
                              reviewId,
                              'rejected',
                            ),
                            child: const Text(
                              'Rejeter',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                          const SizedBox(width: 10),
                          ElevatedButton(
                            onPressed: () => _updateReviewStatus(
                              reviewId,
                              'approved',
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF006D77),
                            ),
                            child: const Text('Approuver'),
                          ),
                        ],
                      ),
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
