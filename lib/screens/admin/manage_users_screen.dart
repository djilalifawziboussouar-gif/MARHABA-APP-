import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/admin/users_admin_provider.dart';

class ManageUsersScreen extends StatelessWidget {
  const ManageUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Users', style: TextStyle(fontFamily: 'Poppins')),
        backgroundColor: const Color(0xFF006D77),
        foregroundColor: Colors.white,
      ),
      body: Consumer<UsersAdminProvider>(
        builder: (context, provider, child) {
          if (provider.users.isEmpty) {
            return const Center(child: Text("No users found."));
          }
          return ListView.builder(
            itemCount: provider.users.length,
            itemBuilder: (context, index) {
              final user = provider.users[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFFC4A454),
                  child: Text(user.name.isNotEmpty ? user.name[0] : 'U', style: const TextStyle(color: Colors.white)),
                ),
                title: Text(user.name, style: const TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold)),
                subtitle: Text('${user.email} - Points: ${user.points}'),
                trailing: IconButton(
                  icon: Icon(user.isBlocked ? Icons.lock : Icons.lock_open, color: user.isBlocked ? Colors.red : Colors.green),
                  onPressed: () {
                    provider.blockUser(user.id, !user.isBlocked);
                  },
                ),
                onLongPress: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Delete User?'),
                      content: Text('Are you sure you want to delete ${user.name}? This action cannot be undone.'),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                        TextButton(
                          onPressed: () {
                            provider.deleteUser(user.id);
                            Navigator.pop(context);
                          },
                          child: const Text('Delete', style: TextStyle(color: Colors.red)),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
