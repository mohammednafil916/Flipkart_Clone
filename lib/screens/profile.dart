import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void logout(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.clear();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  Widget buildMenuTile({
    required IconData icon,
    required String title,
    required Color color,
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.15),
        child: Icon(icon, color: color),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    );
  }

  Widget buildStatCard(String value, String title, Color color) {
    return Expanded(
      child: Container(
        height: 80,
        margin: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: color.withValues(alpha: .1),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 5),
            Text(title, style: const TextStyle(fontSize: 13)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF1F3F6),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // TOP SECTION
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(
                top: 60,
                left: 20,
                right: 20,
                bottom: 25,
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xff2874F0), Color(0xff0A4DBF)],
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Image.asset(
                        "assets/images/flipkart-logo-icon.png",
                        height: 30,
                      ),

                      const SizedBox(width: 10),

                      const Text(
                        "Flipkart",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),

                      const Spacer(),

                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.notifications_none,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  const CircleAvatar(
                    radius: 45,
                    backgroundImage: AssetImage(
                      "assets/images/profile-icon-design-free-vector.jpg",
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "Unknown User",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    "example@gmail.com",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // STATS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  buildStatCard("12", "Orders", Colors.blue),
                  buildStatCard("5", "Wishlist", Colors.red),
                  buildStatCard("3", "Coupons", Colors.green),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ACCOUNT SECTION
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  buildMenuTile(
                    icon: Icons.shopping_bag_outlined,
                    title: "My Orders",
                    color: Colors.blue,
                  ),

                  const Divider(height: 1),

                  buildMenuTile(
                    icon: Icons.favorite_border,
                    title: "Wishlist",
                    color: Colors.red,
                  ),

                  const Divider(height: 1),

                  buildMenuTile(
                    icon: Icons.notifications_none,
                    title: "Notifications",
                    color: Colors.orange,
                  ),

                  const Divider(height: 1),

                  buildMenuTile(
                    icon: Icons.location_on_outlined,
                    title: "Saved Addresses",
                    color: Colors.green,
                  ),

                  const Divider(height: 1),

                  buildMenuTile(
                    icon: Icons.payment,
                    title: "Payments",
                    color: Colors.purple,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // SETTINGS SECTION
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  buildMenuTile(
                    icon: Icons.help_outline,
                    title: "Help Center",
                    color: Colors.teal,
                  ),

                  const Divider(height: 1),

                  buildMenuTile(
                    icon: Icons.settings_outlined,
                    title: "Settings",
                    color: Colors.grey,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // LOGOUT BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () => logout(context),
                  icon: const Icon(Icons.logout),
                  label: const Text(
                    "Logout",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
