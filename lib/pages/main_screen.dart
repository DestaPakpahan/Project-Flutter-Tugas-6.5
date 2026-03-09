import 'package:flutter/material.dart';
import '../widgets/phone_frame.dart';
import 'home_page.dart';
import 'search_page.dart';
import 'setting_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int currentIndex = 0;

  final pages = [
    const HomePage(),
    const SearchPage(),
    const SettingPage(),
  ];

  @override
  Widget build(BuildContext context) {

    return PhoneFrame(
      child: Scaffold(

        body: pages[currentIndex],

        bottomNavigationBar: NavigationBar(
          selectedIndex: currentIndex,

          onDestinationSelected: (index){
            setState(() {
              currentIndex = index;
            });
          },

          destinations: const [

            NavigationDestination(
              icon: Icon(Icons.home),
              label: "Home",
            ),

            NavigationDestination(
              icon: Icon(Icons.search),
              label: "Search",
            ),

            NavigationDestination(
              icon: Icon(Icons.settings),
              label: "Setting",
            ),

          ],
        ),
      ),
    );
  }
}
