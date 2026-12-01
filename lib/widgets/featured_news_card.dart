import 'package:flutter/material.dart';
import 'package:aho_news/core/app_colors.dart';
import 'package:aho_news/models/news.dart';
import 'package:aho_news/widgets/favorite_button.dart';
import 'package:aho_news/widgets/news_image.dart';

/// Kartu berita utama berukuran besar: gambar + teks di atasnya (Stack).
class FeaturedNewsCard extends StatelessWidget {
  final News news;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback onReadMore;

  const FeaturedNewsCard({
    super.key,
    required this.news,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.onReadMore,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        height: 300,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Lapisan 1: gambar
            NewsImage(url: news.imageUrl),

            // Lapisan 2: gradasi gelap agar teks terbaca
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xE60B1556)],
                  stops: [0.4, 1.0],
                ),
              ),
            ),

            // Lapisan 3: tombol bookmark
            Positioned(
              top: 12,
              right: 12,
              child: FavoriteButton(
                isFavorite: isFavorite,
                onTap: onFavoriteTap,
              ),
            ),

            // Lapisan 4: teks
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    news.category.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.accent,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    news.title,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${news.author}  •  ${news.timeAgo}',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: onReadMore,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'Read more',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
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
