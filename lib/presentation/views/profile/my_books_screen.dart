import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';

class MyBooksScreen extends StatelessWidget {
  const MyBooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, // Ikkita bo'lim: Faol va Tarix
      child: Scaffold(
        backgroundColor: AppConstants.backgroundColor,
        appBar: AppBar(
          backgroundColor: AppConstants.primaryColor,
          title: const Text("Mening kitoblarim", style: TextStyle(color: Colors.white)),
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.white),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white60,
            tabs: [
              Tab(text: "Faol ijara"),
              Tab(text: "Tarix"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _ActiveBooksTab(),  // 1-oyna: Hozirgi kitoblar
            _HistoryBooksTab(), // 2-oyna: Topshirilgan kitoblar
          ],
        ),
      ),
    );
  }
}

// --- 1. FAOL KITOBLAR QISMI ---
class _ActiveBooksTab extends StatelessWidget {
  const _ActiveBooksTab();

  @override
  Widget build(BuildContext context) {
    // Agar kitob yo'q bo'lsa:
    // return _buildEmptyState();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        _BookItemCard(
          title: "Clean Code",
          author: "Robert C. Martin",
          status: "Qaytarish: 25-Fev",
          statusColor: Colors.orange,
          imageUrl: "https://m.media-amazon.com/images/I/41xShlnTZTL._SX218_BO1,204,203,200_QL40_FMwebp_.jpg",
          isOverdue: false,
        ),
        _BookItemCard(
          title: "Algoritmlar",
          author: "Donald Knuth",
          status: "Muddati o'tgan!",
          statusColor: Colors.red,
          imageUrl: "https://m.media-amazon.com/images/I/41vP32FkRcL._SX218_BO1,204,203,200_QL40_FMwebp_.jpg",
          isOverdue: true,
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.book_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          const Text("Hozircha kitoblar yo'q", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

// --- 2. TARIX QISMI ---
class _HistoryBooksTab extends StatelessWidget {
  const _HistoryBooksTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        _BookItemCard(
          title: "O'tgan kunlar",
          author: "Abdulla Qodiriy",
          status: "Topshirildi: 10-Yan",
          statusColor: Colors.green,
          imageUrl: "https://assets.asaxiy.uz/product/items/desktop/5e15bc9d92367.jpg.webp",
          isHistory: true,
        ),
        _BookItemCard(
          title: "Flutter Apprentice",
          author: "Ray Wenderlich",
          status: "Topshirildi: 05-Dek",
          statusColor: Colors.green,
          imageUrl: "https://z-lib.io/images/books/flutter-apprentice-3rd-edition.jpg",
          isHistory: true,
        ),
      ],
    );
  }
}

// --- UMUMIY CARD DIZAYNI ---
class _BookItemCard extends StatelessWidget {
  final String title;
  final String author;
  final String status;
  final Color statusColor;
  final String imageUrl;
  final bool isOverdue;
  final bool isHistory;

  const _BookItemCard({
    required this.title,
    required this.author,
    required this.status,
    required this.statusColor,
    required this.imageUrl,
    this.isOverdue = false,
    this.isHistory = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // 1. Kitob Rasmi
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl,
                width: 60,
                height: 90,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 60,
                  height: 90,
                  color: Colors.grey[200],
                  child: const Icon(Icons.broken_image, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(width: 16),

            // 2. Kitob ma'lumotlari
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppConstants.textPrimaryColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    author,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppConstants.textSecondaryColor,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Status chipi
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: statusColor.withOpacity(0.2)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isHistory ? Icons.check_circle : (isOverdue ? Icons.warning : Icons.access_time),
                          size: 14,
                          color: statusColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          status,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: statusColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}