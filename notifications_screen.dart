import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Food Availability Alerts',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2C3E50),
                ),
          ),
          const SizedBox(height: 16),
          // Notification settings
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Notification Preferences',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    title: const Text('Push Notifications'),
                    value: true,
                    onChanged: (value) {},
                  ),
                  SwitchListTile(
                    title: const Text('Email Notifications'),
                    value: false,
                    onChanged: (value) {},
                  ),
                  SwitchListTile(
                    title: const Text('Canteen Updates'),
                    value: true,
                    onChanged: (value) {},
                  ),
                  SwitchListTile(
                    title: const Text('Event Leftovers'),
                    value: true,
                    onChanged: (value) {},
                  ),
                  SwitchListTile(
                    title: const Text('Hostel Surplus'),
                    value: true,
                    onChanged: (value) {},
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Recent Notifications',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          _buildNotificationItem(
            'New food available at Main Canteen',
            '15 servings of mixed dishes available until 7 PM',
            Icons.fastfood,
            const Color(0xFF2E86C1),
          ),
          _buildNotificationItem(
            'Tech Fest ending soon - surplus food alert',
            'Various snacks and meals available for pickup',
            Icons.event,
            const Color(0xFF27AE60),
          ),
          _buildNotificationItem(
            'South Hostel has extra meals',
            'Rice, curry, and chapati available until 8 PM',
            Icons.house,
            const Color(0xFF7CB342),
          ),
          _buildNotificationItem(
            'Food safety reminder',
            'Remember to check freshness tags before consumption',
            Icons.warning,
            const Color(0xFFE74C3C),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(
      String title, String content, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(content),
        trailing: const Text(
          '2h ago',
          style: TextStyle(color: Color(0xFF7F8C8D), fontSize: 12),
        ),
      ),
    );
  }
}