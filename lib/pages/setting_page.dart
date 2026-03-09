import 'package:flutter/material.dart';
import 'get_started_page.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {

    return ListView(

      padding: const EdgeInsets.all(20),

      children: [

        const SizedBox(height: 20),

        const Text(
          "Settings",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 30),

        Card(
          child: ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Profile"),
            subtitle: const Text("User information"),
            onTap: () {},
          ),
        ),

        Card(
          child: ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text("Notifications"),
            subtitle: const Text("Notification settings"),
            onTap: () {},
          ),
        ),

        Card(
          child: ListTile(
            leading: const Icon(Icons.info),
            title: const Text("About App"),
            subtitle: const Text("Random Menu Makanan"),
            onTap: () {},
          ),
        ),

        const SizedBox(height: 40),

        ElevatedButton.icon(

          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            padding: const EdgeInsets.all(15),
          ),

          onPressed: () {

            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => const GetStartedPage(),
              ),
              (route) => false,
            );

          },

          icon: const Icon(Icons.logout),

          label: const Text("Logout"),
        )

      ],
    );
  }
}
