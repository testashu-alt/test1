import 'package:flutter/material.dart';
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Food Redistribution Dashboard',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2C3E50),
                ),
          ),
          const SizedBox(height: 16),
          // Statistics Cards
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Food Saved Today',
                  '42 kg',
                  Icons.restaurant,
                  const Color(0xFF2E86C1),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatCard(
                  'People Served',
                  '78',
                  Icons.people,
                  const Color(0xFF27AE60),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'CO₂ Saved',
                  '105 kg',
                  Icons.cloud,
                  const Color(0xFFF39C12),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatCard(
                  'Active Listings',
                  '15',
                  Icons.list,
                  const Color(0xFF9B59B6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Recent Available Food',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          // Recent food listings
          _buildFoodListingCard(
            'Campus Canteen',
            'Mixed Vegetarian Meals',
            'Available for 3 more hours',
            Icons.restaurant,
          ),
          _buildFoodListingCard(
            'Tech Fest 2023',
            'Sandwiches and Snacks',
            'Available for 1 more hour',
            Icons.event,
          ),
          _buildFoodListingCard(
            'North Hostel',
            'Rice and Curry',
            'Available for 4 more hours',
            Icons.house,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              title,
              style: const TextStyle(color: Color(0xFF7F8C8D)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFoodListingCard(
      String location, String foodType, String status, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF2E86C1).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: const Color(0xFF2E86C1)),
        ),
        title: Text(location),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(foodType),
            const SizedBox(height: 4),
            Text(
              status,
              style: const TextStyle(color: Color(0xFF27AE60)),
            ),
          ],
        ),
        trailing: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E86C1),
            foregroundColor: Colors.white,
          ),
          child: const Text('Reserve'),
        ),
      ),
    );
  }
}