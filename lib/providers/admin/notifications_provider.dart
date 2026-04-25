import 'package:flutter/material.dart';
import '../../models/notification_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationsProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<NotificationModel> _notifications = [];
  List<NotificationModel> get notifications => _notifications;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  NotificationsProvider() {
    _fetchNotifications();
  }

  void _fetchNotifications() {
    _firestore.collection('notifications')
        .orderBy('sentAt', descending: true)
        .snapshots()
        .listen((snapshot) {
      _notifications = snapshot.docs.map((doc) => NotificationModel.fromMap(doc.data(), doc.id)).toList();
      notifyListeners();
    });
  }

  Future<void> sendNotification(NotificationModel notification) async {
    _isLoading = true;
    notifyListeners();
    try {
      final docRef = await _firestore.collection('notifications').add(notification.toMap());
      await docRef.update({'id': docRef.id, 'status': 'sent', 'sentAt': FieldValue.serverTimestamp()});
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> deleteNotification(String id) async {
    await _firestore.collection('notifications').doc(id).delete();
  }
}
