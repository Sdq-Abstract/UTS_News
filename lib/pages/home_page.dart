import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aho_news/core/app_colors.dart';
import 'package:aho_news/data/dummy_news.dart';
import 'package:aho_news/models/news.dart';
import 'package:aho_news/providers/news_provider.dart';
import 'package:aho_news/widgets/category_chips.dart';
import 'package:aho_news/widgets/featured_news_card.dart';
import 'package:aho_news/widgets/news_detail_sheet.dart';
import 'package:aho_news/widgets/news_list_item.dart';

/// Halaman utama (single screen).
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();
    final news = provider.news;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: judul + tombol cari
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'AHO News',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: provider.toggleSearch,
                    icon: Icon(
                      provider.isSearching ? Icons.close : Icons.search,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),

            // Kolom pencarian (muncul saat ikon cari ditekan)
            if (provider.isSearching)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: TextField(
                  autofocus: true,
                  onChanged: provider.setQuery,
                  style: const TextStyle(color: AppColors.textPrimary),
                  decoration: InputDecoration(
                    hintText: 'Search news...',
                    hintStyle: const TextStyle(color: AppColors.textSecondary),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: AppColors.textSecondary,
                    ),
                    filled: true,
                    fillColor: AppColors.card,
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

            // Filter kategori
            CategoryChips(
              categories: newsCategories,
              selected: provider.selectedCategory,
              onSelected: provider.selectCategory,
            ),
            const SizedBox(height: 16),

            // Konten berita
            Expanded(
              child: news.isEmpty ? const _EmptyState() : _NewsList(news: news),
            ),
          ],
        ),
      ),
    );
  }
}

class _NewsList extends StatelessWidget {
  final List<News> news;

  const _NewsList({required this.news});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();
    final featured = news.first;
    final others = news.skip(1).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      children: [
        FeaturedNewsCard(
          news: featured,
          isFavorite: provider.isFavorite(featured.id),
          onFavoriteTap: () => provider.toggleFavorite(featured.id),
          onReadMore: () => showNewsDetail(context, featured),
        ),
        if (others.isNotEmpty) ...[
          const SizedBox(height: 24),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Latest News',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'See More',
                style: TextStyle(
                  color: AppColors.accent,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...others.map(
            (item) => NewsListItem(
              news: item,
              isFavorite: provider.isFavorite(item.id),
              onFavoriteTap: () => provider.toggleFavorite(item.id),
              onReadMore: () => showNewsDetail(context, item),
            ),
          ),
        ],
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off, size: 56, color: AppColors.textSecondary),
          SizedBox(height: 12),
          Text(
            'No news found',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
