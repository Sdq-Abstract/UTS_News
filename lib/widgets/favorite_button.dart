import 'package:flutter/material.dart';
import 'package:aho_news/core/app_colors.dart';

/// Tombol bookmark bulat (komponen interaktif: favorit).
class FavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onTap;

  const FavoriteButton({
    super.key,
    required this.isFavorite,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: const BoxDecoration(
          color: Color(0x66000000),
          shape: BoxShape.circle,
        ),
        child: Icon(
          isFavorite ? Icons.bookmark : Icons.bookmark_border,
          size: 20,
          color: isFavorite ? AppColors.accent : Colors.white,
        ),
      ),
    );
  }
}
