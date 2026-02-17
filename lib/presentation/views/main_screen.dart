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

  // Sahifalar ro'yxati
  final List<Widget> _screens = const [
    HomeScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Klaviatura chiqqanda buzilmasligi uchun
      resizeToAvoidBottomInset: false,
      backgroundColor: AppConstants.backgroundColor, // Asosiy fon

      // Sahifalarni "Stack" qilib ushlab turadi (reload bo'lmaydi)
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),

      // O'rtadagi Katta Tugma (FAB)
      floatingActionButton: Container(
        height: 64, // Kattaroq va qulayroq o'lcham
        width: 64,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: AppConstants.primaryGradient,
          boxShadow: [
            BoxShadow(
              color: AppConstants.primaryColor.withOpacity(0.4),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () => _navigateToScanner(context),
          backgroundColor: Colors.transparent, // Gradient ko'rinishi uchun
          elevation: 0, // Soya Containerda berildi
          shape: const CircleBorder(),
          child: const Icon(Icons.qr_code_scanner, size: 30, color: Colors.white),
        ),
      ),

      // FAB joylashuvi
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // Pastki Menyu
      bottomNavigationBar: _buildBottomAppBar(),
    );
  }

  // Skanerga o'tish logikasi
  void _navigateToScanner(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const QRScannerScreen()),
    );
  }

  Widget _buildBottomAppBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(), // O'rtasini qirqish
      notchMargin: 10, // Qirqim va tugma orasidagi masofa
      elevation: 20,
      shadowColor: Colors.black.withOpacity(0.2),
      color: Colors.white,
      padding: EdgeInsets.zero, // Ortiqcha paddingni olib tashlash
      height: 70,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Chap tomon (Asosiy)
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavItem(
                  icon: Icons.home_rounded,
                  activeIcon: Icons.home_rounded,
                  label: "Asosiy",
                  index: 0,
                ),
              ],
            ),
          ),

          // O'rtadagi bo'shliq (FAB uchun)
          const SizedBox(width: 40),

          // O'ng tomon (Profil)
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavItem(
                  icon: Icons.person_outline_rounded,
                  activeIcon: Icons.person_rounded,
                  label: "Profil",
                  index: 1,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
  }) {
    final bool isSelected = _currentIndex == index;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          setState(() {
            _currentIndex = index;
          });
        },
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animatsiyali Icon
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) {
                  return ScaleTransition(scale: animation, child: child);
                },
                child: Icon(
                  isSelected ? activeIcon : icon,
                  key: ValueKey<bool>(isSelected),
                  color: isSelected ? AppConstants.primaryColor : Colors.grey,
                  size: 26,
                ),
              ),
              const SizedBox(height: 4),
              // Matn
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? AppConstants.primaryColor : Colors.grey,
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}