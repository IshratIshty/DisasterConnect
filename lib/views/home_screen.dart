import 'package:flutter/material.dart';
import '../main.dart';
import 'alerts_screen.dart';
import 'shelter_screen.dart';
import 'offline_guide_screen.dart';
import 'emergency_contacts_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DisasterConnect - বাংলাদেশ'),
        centerTitle: true,
        backgroundColor: const Color(0xFFC0392B),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'লগ আউট',
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildFeatureCard(
              context,
              'Flood/Cyclone Alerts',
              Icons.warning_amber_rounded,
              Colors.orange,
                  () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AlertsScreen()),
                );
              },
            ),
            _buildFeatureCard(
              context,
              'Nearby Shelter',
              Icons.home_work_rounded,
              Colors.blue,
                  () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ShelterScreen()),
                );
              },
            ),
            _buildFeatureCard(
              context,
              'Offline Guide',
              Icons.menu_book_rounded,
              Colors.green,
                  () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const OfflineGuideScreen()),
                );
              },
            ),
            _buildFeatureCard(
              context,
              'Missing Person',
              Icons.person_search_rounded,
              Colors.purple,
                  () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MissingPersonScreen(userRole: 'User'),
                  ),
                );
              },
            ),
            _buildFeatureCard(
              context,
              'Emergency Contacts',
              Icons.phone_in_talk_rounded,
              Colors.red,
                  () {
                Navigator.push(
                  context,

                  MaterialPageRoute(builder: (context) => EmergencyContactsScreen()),
                );
              },
            ),
            _buildFeatureCard(
              context,
              "I'm Safe Status",
              Icons.verified_user_rounded,
              Colors.teal,
                  () {

              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
      BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color.withValues(alpha: 0.12),
              child: Icon(icon, size: 30, color: color),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Color(0xFF2C3E50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}