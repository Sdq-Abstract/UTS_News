import 'package:flutter/material.dart';
import 'package:aho_news/core/app_colors.dart';
import 'package:aho_news/models/news.dart';
import 'package:aho_news/widgets/favorite_button.dart';
import 'package:aho_news/widgets/news_image.dart';

class NewsListItem extends StatelessWidget {
  final News news;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback onReadMore;

  const NewsListItem({
    super.key,
    required this.news,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.onReadMore,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.card,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: NewsImage(url: news.imageUrl, width: 90, height: 90),
            ),
            const SizedBox(width: 12),

            // Expanded: teks mengisi sisa lebar, mencegah overflow
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    news.category.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.accent,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    news.title,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${news.author}  •  ${news.timeAgo}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextButton(
                    onPressed: onReadMore,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.accent,
                      padding: EdgeInsets.zero,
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
            const SizedBox(width: 8),
            FavoriteButton(isFavorite: isFavorite, onTap: onFavoriteTap),
          ],
        ),
      ),
    );
  }
}
