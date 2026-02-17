import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import 'home/home_screen.dart';
import 'profile/profile_screen.dart';
import 'scanner/qr_scanner_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const QRScannerScreen(),
            ),
          );
        },
        backgroundColor: AppConstants.primaryColor,
        elevation: 8,
        child: Container(
          decoration: BoxDecoration(
            gradient: AppConstants.primaryGradient,
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: Icon(
              Icons.qr_code_scanner,
              color: Colors.white,
              size: 28,
            ),
          ),
        ),
      ),

      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: _buildBottomAppBar(),
    );
  }

  Widget _buildBottomAppBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      elevation: 8,
      color: AppConstants.whiteColor,
      child: SizedBox(
        height: 75, // 🔥 65 o‘rniga 75 — overflow yo‘q
        child: Row(
          children: [
            Expanded(
              child: _buildNavItem(
                icon: Icons.home_outlined,
                activeIcon: Icons.home,
                label: 'Asosiy',
                index: 0,
              ),
            ),
            const SizedBox(width: 60), // FAB uchun joy
            Expanded(
              child: _buildNavItem(
                icon: Icons.person_outline,
                activeIcon: Icons.person,
                label: 'Profil',
                index: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
  }) {
    final isActive = _currentIndex == index;

    return InkWell(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // 🔥 center qildik
          children: [
            Icon(
              isActive ? activeIcon : icon,
              color: isActive
                  ? AppConstants.primaryColor
                  : AppConstants.greyColor,
              size: 26,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight:
                isActive ? FontWeight.w600 : FontWeight.normal,
                color: isActive
                    ? AppConstants.primaryColor
                    : AppConstants.greyColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
