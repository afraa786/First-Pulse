import 'package:flutter/material.dart';
import '../screens/Doctor_screen.dart';
import '../screens/Medical_screen.dart';
import '../screens/ChatBot_Screen.dart';
import '../screens/document_chatbot_screen.dart'; // ✅ Import your new screen
import '../screens/FindHospital_screen.dart'; // ✅ Import the new Find Hospital screen

class CustomDrawer extends StatelessWidget {
  final Function(int) onItemTap;

// In your CustomDrawer widget constructor, add:
final bool isFirstPulse;

// Then update the drawer items based on isFirstPulse:
List<Map<String, dynamic>> get drawerItems {
  if (isFirstPulse) {
    return [
      {'icon': Icons.home, 'label': 'Home', 'route': 0},
      {'icon': Icons.school, 'label': 'Learning Module', 'route': 1},
      {'icon': Icons.emergency, 'label': 'Emergency Guide', 'route': 2},
      {'icon': Icons.person, 'label': 'Safety Profile', 'route': 3},
      {'icon': Icons.medical_services, 'label': 'First Aid Kit', 'route': null},
      {'icon': Icons.location_on, 'label': 'Find Help Nearby', 'route': null},
      {'icon': Icons.settings, 'label': 'Safety Settings', 'route': null},
    ];
  } else {
    return [
      // Original drawer items
      {'icon': Icons.home, 'label': 'Home', 'route': 0},
      {'icon': Icons.group, 'label': 'Community', 'route': 1},
      {'icon': Icons.medication, 'label': 'Nutrition', 'route': 2},
      {'icon': Icons.person, 'label': 'My Info', 'route': 3},
    ];
  }
}
  const CustomDrawer({
    super.key,
    required this.onItemTap,
    this.isFirstPulse = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      backgroundColor: isDark
          ? const Color(0xFF1A1A1A)
          : Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Drawer header
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF14213D),
                  const Color(0xFF14213D).withOpacity(0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.health_and_safety,
                  color: Color(0xFFFCA311),
                  size: 40,
                ),
                SizedBox(height: 12),
                Text(
                  'Aarogya Sahayak',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  'Your Health Companion',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFFFCA311),
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // Main drawer items
          _buildDrawerItem(
            context,
            Icons.home_outlined,
            Icons.home,
            "Home",
            0,
            isDark,
          ),
          _buildDrawerItem(
            context,
            Icons.chat_bubble_outline,
            Icons.chat,
            "AI Chatbot",
            1,
            isDark,
            onTapOverride: () {
              Navigator.pop(context);
              Future.delayed(
                const Duration(milliseconds: 250),
                    () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ChatBotScreen(),
                    ),
                  );
                },
              );
            },
          ),
          _buildDrawerItem(
            context,
            Icons.people_outline,
            Icons.people,
            "Emergency Guide",
            2,
            isDark,
          ),
          _buildDrawerItem(
            context,
            Icons.restaurant_outlined,
            Icons.restaurant,
            "Nutrition",
            3,
            isDark,
          ),
          _buildDrawerItem(
            context,
            Icons.person_outline,
            Icons.person,
            "My Info",
            4,
            isDark,
          ),

          // ✅ New Feature: Document Assistant
          _buildDrawerItem(
            context,
            Icons.document_scanner_outlined,
            Icons.document_scanner,
            "Ask Questions About Your Report",
            5,
            isDark,
            onTapOverride: () {
              Navigator.pop(context);
              Future.delayed(
                const Duration(milliseconds: 250),
                    () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                      const DocumentChatBotScreen(),
                    ),
                  );
                },
              );
            },
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Divider(),
          ),

          // Special drawer items
          _buildSpecialDrawerItem(
            context,
            Icons.medical_services_outlined,
            Icons.medical_services,
            "Doctor",
            isDark,
            onTapOverride: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Doctor_screen(),
                ),
              );
            },
          ),
          _buildSpecialDrawerItem(
            context,
            Icons.local_pharmacy_outlined,
            Icons.local_pharmacy,
            "Medical Store",
            isDark,
            onTapOverride: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Medical_screen(),
                ),
              );
            },
          ),

          // New Special drawer item: Find Hospital
          _buildSpecialDrawerItem(
            context,
            Icons.local_hospital_outlined,
            Icons.local_hospital,
            "Find Hospital",
            isDark,
            onTapOverride: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HospitalFinderMaps(),
                ),
              );
            },
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Regular drawer item
  Widget _buildDrawerItem(
      BuildContext context,
      IconData outlinedIcon,
      IconData filledIcon,
      String title,
      int index,
      bool isDark, {
        VoidCallback? onTapOverride,
      }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(
          outlinedIcon,
          color: isDark
              ? Colors.white70
              : const Color(0xFF14213D).withOpacity(0.8),
          size: 24,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isDark ? Colors.white : const Color(0xFF14213D),
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        onTap: onTapOverride ?? () => onItemTap(index),
        hoverColor: const Color(0xFF14213D).withOpacity(0.1),
        splashColor: const Color(0xFF14213D).withOpacity(0.2),
      ),
    );
  }

  // Special drawer item (Doctor / Medical Store)
  Widget _buildSpecialDrawerItem(
      BuildContext context,
      IconData outlinedIcon,
      IconData filledIcon,
      String title,
      bool isDark, {
        VoidCallback? onTapOverride,
      }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: [
            const Color(0xFFFCA311).withOpacity(0.1),
            const Color(0xFFFCA311).withOpacity(0.05),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: ListTile(
        leading: Icon(
          outlinedIcon,
          color: const Color(0xFFFCA311),
          size: 24,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isDark ? Colors.white : const Color(0xFF14213D),
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Color(0xFFFCA311),
          size: 16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        onTap: onTapOverride,
        hoverColor: const Color(0xFFFCA311).withOpacity(0.1),
        splashColor: const Color(0xFFFCA311).withOpacity(0.2),
      ),
    );
  }
}
