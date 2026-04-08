import 'package:flutter/material.dart';
import '../models/user.dart';

class UserDetailPage extends StatelessWidget {
  final User user;

  const UserDetailPage({super.key, required this.user});

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.teal[600]),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 11, color: Colors.grey)),
                const SizedBox(height: 2),
                Text(value,
                    style: const TextStyle(fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(user.name),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Avatar
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.teal[100],
              child: Text(
                user.name[0],
                style: TextStyle(
                    fontSize: 32,
                    color: Colors.teal[700],
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            Text(user.name,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold)),
            Text('@${user.website}',
                style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),

            // Infos
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _infoRow(Icons.email_outlined, 'Email', user.email),
                    const Divider(height: 1),
                    _infoRow(Icons.phone_outlined, 'Phone', user.phone),
                    const Divider(height: 1),
                    _infoRow(Icons.location_on_outlined, 'Address',
                        '${user.address.street}, ${user.address.city} ${user.address.zipcode}'),
                    const Divider(height: 1),
                    _infoRow(Icons.business_outlined, 'Company',
                        user.company.name),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}