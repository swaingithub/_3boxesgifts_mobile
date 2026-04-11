import 'package:flutter/foundation.dart';
import '../../../core/models/product.dart';

class FavoriteService {
  // Singleton pattern
  static final FavoriteService _instance = FavoriteService._internal();
  factory FavoriteService() => _instance;
  FavoriteService._internal();

  final ValueNotifier<List<String>> favoriteIds = ValueNotifier<List<String>>([]);

  void toggleFavorite(String productId) {
    if (favoriteIds.value.contains(productId)) {
      favoriteIds.value = List.from(favoriteIds.value)..remove(productId);
    } else {
      favoriteIds.value = List.from(favoriteIds.value)..add(productId);
    }
  }

  bool isFavorite(String productId) {
    return favoriteIds.value.contains(productId);
  }

  int get count => favoriteIds.value.length;
}
