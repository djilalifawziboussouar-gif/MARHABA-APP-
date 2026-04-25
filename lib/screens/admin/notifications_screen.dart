import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/admin/notifications_provider.dart';
import '../../models/notification_model.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications', style: TextStyle(fontFamily: 'Poppins')),
        backgroundColor: const Color(0xFF006D77),
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFC4A454),
        child: const Icon(Icons.add),
        onPressed: () => _showAddNotificationDialog(context),
      ),
      body: Consumer<NotificationsProvider>(
        builder: (context, provider, child) {
          if (provider.notifications.isEmpty) {
            return const Center(child: Text("No notifications sent."));
          }
          return ListView.builder(
            itemCount: provider.notifications.length,
            itemBuilder: (context, index) {
              final notif = provider.notifications[index];
              return ListTile(
                title: Text(notif.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(notif.message),
                trailing: Text(notif.status, style: TextStyle(
                  color: notif.status == 'sent' ? Colors.green : Colors.grey,
                )),
                onLongPress: () {
                  provider.deleteNotification(notif.id);
                },
              );
            },
          );
        },
      ),
    );
  }

  void _showAddNotificationDialog(BuildContext context) {
    final titleCtrl = TextEditingController();
    final messageCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Send Notification'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Title')),
              const SizedBox(height: 10),
              TextField(controller: messageCtrl, decoration: const InputDecoration(labelText: 'Message'), maxLines: 3),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            TextButton(
              onPressed: () {
                if (titleCtrl.text.isNotEmpty && messageCtrl.text.isNotEmpty) {
                  final provider = Provider.of<NotificationsProvider>(context, listen: false);
                  provider.sendNotification(NotificationModel(
                    id: '',
                    title: titleCtrl.text,
                    message: messageCtrl.text,
                    type: 'general',
                    targetUsers: 'all',
                    status: 'pending',
                  ));
                  Navigator.pop(context);
                }
              },
              child: const Text('Send'),
            )
          ],
        );
      }
    );
  }
}
