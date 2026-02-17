import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: AppBar(
        title: const Text("Sevimlilar"),
        backgroundColor: AppConstants.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildFavBookCard(
            context,
            "Python asoslari",
            "Anvar Narzullayev",
            "https://assets.asaxiy.uz/product/items/desktop/5e15bc9d92367.jpg.webp",
          ),
          _buildFavBookCard(
            context,
            "Rich Dad Poor Dad",
            "Robert Kiyosaki",
            "https://m.media-amazon.com/images/I/81bsw6fnUiL._AC_UF1000,1000_QL80_.jpg",
          ),
          _buildFavBookCard(
            context,
            "Atomic Habits",
            "James Clear",
            "https://m.media-amazon.com/images/I/81bgEBanT5L._AC_UF1000,1000_QL80_.jpg",
          ),
        ],
      ),
    );
  }

  Widget _buildFavBookCard(BuildContext context, String title, String author, String imgUrl) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5)),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              imgUrl,
              width: 70,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder: (c,e,s) => Container(width: 70, height: 100, color: Colors.grey[200], child: const Icon(Icons.book)),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(author, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppConstants.primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          minimumSize: const Size(0, 36),
                        ),
                        child: const Text("Ijaraga olish"),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton(
                      onPressed: () {
                        // O'chirish logikasi
                      },
                      icon: const Icon(Icons.favorite, color: AppConstants.errorColor),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}