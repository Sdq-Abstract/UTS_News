import 'package:flutter/foundation.dart';
import 'package:aho_news/data/dummy_news.dart';
import 'package:aho_news/models/news.dart';

/// Menyimpan state: kategori terpilih, kata kunci pencarian, dan bookmark.
/// UI cukup membaca state ini, tanpa logika filter di dalam widget.
class NewsProvider extends ChangeNotifier {
  String _selectedCategory = 'All';
  String _query = '';
  bool _isSearching = false;
  final Set<int> _favoriteIds = {};

  String get selectedCategory => _selectedCategory;
  bool get isSearching => _isSearching;

  /// Berita yang sudah difilter berdasarkan kategori dan pencarian.
  List<News> get news {
    return dummyNews.where((item) {
      final matchCategory =
          _selectedCategory == 'All' || item.category == _selectedCategory;
      final matchQuery = item.title.toLowerCase().contains(
        _query.toLowerCase(),
      );
      return matchCategory && matchQuery;
    }).toList();
  }

  bool isFavorite(int id) => _favoriteIds.contains(id);

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void toggleSearch() {
    _isSearching = !_isSearching;
    if (!_isSearching) _query = '';
    notifyListeners();
  }

  void toggleFavorite(int id) {
    if (!_favoriteIds.remove(id)) {
      _favoriteIds.add(id);
    }
    notifyListeners();
  }
}
