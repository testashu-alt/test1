import 'package:flutter/material.dart';

class FoodListingsScreen extends StatelessWidget {
  const FoodListingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Available Food Listings',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2C3E50),
                ),
          ),
          const SizedBox(height: 16),
          // Filter chips
          Wrap(
            spacing: 8,
            children: [
              FilterChip(
                label: const Text('All'),
                selected: true,
                onSelected: (bool value) {},
              ),
              FilterChip(
                label: const Text('Canteens'),
                selected: false,
                onSelected: (bool value) {},
              ),
              FilterChip(
                label: const Text('Hostels'),
                selected: false,
                onSelected: (bool value) {},
              ),
              FilterChip(
                label: const Text('Events'),
                selected: false,
                onSelected: (bool value) {},
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Food listings
          _buildFoodListingCard(
            'Main Canteen',
            'Vegetable Pulao, Curry, Salad',
            'Available until 7:00 PM',
            '15 servings',
            Icons.restaurant,
          ),
          _buildFoodListingCard(
            'Engineering Block',
            'Sandwiches, Cookies, Fruit',
            'Available until 6:30 PM',
            '22 servings',
            Icons.architecture,
          ),
          _buildFoodListingCard(
            'South Hostel',
            'Chapati, Dal, Rice',
            'Available until 8:00 PM',
            '18 servings',
            Icons.house,
          ),
          _buildFoodListingCard(
            'Annual Conference',
            'Lunch Boxes (Various)',
            'Available until 5:45 PM',
            '35 servings',
            Icons.event,
          ),
        ],
      ),
    );
  }

  Widget _buildFoodListingCard(String location, String foodItems,
      String availability, String servings, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E86C1).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: const Color(0xFF2E86C1)),
                ),
                const SizedBox(width: 12),
                Text(
                  location,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              foodItems,
              style: const TextStyle(color: Color(0xFF7F8C8D)),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.access_time, size: 16, color: Color(0xFF7F8C8D)),
                const SizedBox(width: 4),
                Text(availability),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.restaurant, size: 16, color: Color(0xFF7F8C8D)),
                const SizedBox(width: 4),
                Text(servings),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('View Details'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E86C1),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Reserve Pickup'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}