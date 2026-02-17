import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import 'my_books_screen.dart';
import 'profile_info_screen.dart';
import 'favorites_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // 1. Dinamik Header
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            stretch: true,
            backgroundColor: AppConstants.primaryColor,
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              background: _buildHeader(),
            ),
          ),

          // 2. Asosiy Kontent
          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -30),
              child: Container(
                decoration: const BoxDecoration(
                  color: AppConstants.backgroundColor,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(AppConstants.borderRadiusXLarge),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      // Statistika
                      const _StatsSection(),

                      const SizedBox(height: 25),

                      // 1-Guruh: Asosiy
                      _buildMenuSection(
                        title: "Asosiy",
                        items: [
                          _MenuItem(
                            icon: Icons.person_outline,
                            title: 'Profil ma\'lumotlari',
                            onTap: () => _navigateToPage(context, "Profil ma'lumotlari"),
                          ),
                          _MenuItem(
                            icon: Icons.book_outlined,
                            title: 'Mening kitoblarim',
                            onTap: () => _navigateToPage(context, "Mening kitoblarim"),
                          ),
                          _MenuItem(
                            icon: Icons.favorite_border,
                            title: 'Sevimlilar',
                            onTap: () => _navigateToPage(context, "Sevimlilar"),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // 2-Guruh: Ilova
                      _buildMenuSection(
                        title: "Ilova",
                        items: [
                          _MenuItem(
                            icon: Icons.settings_outlined,
                            title: 'Sozlamalar',
                            onTap: () => _navigateToPage(context, "Sozlamalar"),
                          ),
                          _MenuItem(
                            icon: Icons.info_outline,
                            title: 'Ilova haqida',
                            subtitle: AppConstants.appVersion,
                            onTap: () => _showAppInfoDialog(context),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // Chiqish tugmasi
                      _buildLogoutButton(context),

                      const SizedBox(height: 50),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Yordamchi Funksiyalar (Logic) ---

  // 1. Sahifaga o'tish funksiyasi (TO'LIQ ISHLAYDI)
  void _navigateToPage(BuildContext context, String pageTitle) {
    Widget targetPage;

    switch (pageTitle) {
      case "Profil ma'lumotlari":
        targetPage = const ProfileInfoScreen(); // Endi ishlaydi
        break;
      case "Mening kitoblarim":
        targetPage = const MyBooksScreen();
        break;
      case "Sevimlilar":
        targetPage = const FavoritesScreen();
        break;
      case "Sozlamalar":
        targetPage = const SettingsScreen();
        break;
      default:
        targetPage = _PlaceholderPage(title: pageTitle);
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => targetPage),
    );
  }

  // 2. Chiqish dialogini ko'rsatish
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Chiqish"),
        content: const Text("Haqiqatan ham tizimdan chiqmoqchimisiz?"),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Yo'q", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Dialogni yopish
              // Keyinchalik bu yerga LoginScreen ga qaytish kodini yozasiz
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.errorColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text("Ha, chiqish", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // 3. Ilova haqida dialog
  void _showAppInfoDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: "TATU Library",
      applicationVersion: "1.0.0",
      applicationIcon: const Icon(Icons.library_books, size: 50, color: AppConstants.primaryColor),
      children: [
        const Text("Bu ilova orqali siz kitoblarni onlayn band qilishingiz mumkin."),
      ],
    );
  }

  // --- UI Widgetlar ---

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(gradient: AppConstants.primaryGradient),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
            ),
            child: const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage('https://placeholder.com/user_avatar.png'),
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 50, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'Asilbek Abdullayev',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'ID: 2110405',
              style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuSection({required String title, required List<Widget> items}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10, bottom: 8),
          child: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _showLogoutDialog(context),
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: AppConstants.errorColor.withOpacity(0.5)),
            borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
            color: AppConstants.errorColor.withOpacity(0.05),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout_rounded, color: AppConstants.errorColor),
              SizedBox(width: 10),
              Text('Tizimdan chiqish', style: TextStyle(color: AppConstants.errorColor, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}

// Statistika bo'limi
class _StatsSection extends StatelessWidget {
  const _StatsSection();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildStatItem('3', 'Bronlangan', Icons.bookmark_added, Colors.blue),
        const SizedBox(width: 15),
        _buildStatItem('12', 'O\'qilgan', Icons.history, Colors.orange),
        const SizedBox(width: 15),
        _buildStatItem('4.8', 'Reyting', Icons.star, Colors.amber),
      ],
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _MenuItem({required this.icon, required this.title, this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppConstants.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppConstants.primaryColor, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      subtitle: subtitle != null ? Text(subtitle!) : null,
      trailing: const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
    );
  }
}

// Vaqtincha sahifa (xatolik bermasligi uchun)
class _PlaceholderPage extends StatelessWidget {
  final String title;
  const _PlaceholderPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.construction, size: 80, color: Colors.grey[300]),
            const SizedBox(height: 20),
            Text("$title sahifasi", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text("Bu qism tez orada qo'shiladi...", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}