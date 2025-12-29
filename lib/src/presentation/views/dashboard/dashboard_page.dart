import 'package:flutter/material.dart';
import 'package:mysivi_ai/src/presentation/views/dashboard/home/home_page.dart';
import 'package:mysivi_ai/src/presentation/views/dashboard/offers/offers_page.dart';
import 'package:mysivi_ai/src/presentation/views/dashboard/settings/settings_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final PageController _pageController = PageController(initialPage: 0);

  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const OffersPage(),
    const SettingsPage(),
  ];

  void _onTap(int index) {
    setState(() {
      _currentIndex = index;
    });

    _pageController.jumpToPage(_currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: _onTap,
        children: _pages,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blue.shade800,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        onTap: _onTap,
        items: [
          BottomNavigationBarItem(label: "Home", icon: Icon(Icons.message)),

          BottomNavigationBarItem(
            label: "Offers",
            icon: Icon(Icons.local_offer_outlined),
          ),

          BottomNavigationBarItem(
            label: "Settings",
            icon: Icon(Icons.settings),
          ),
        ],
      ),
    );
  }
}
