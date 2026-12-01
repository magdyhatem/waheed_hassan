import 'package:flutter/foundation.dart';
import '../../models/product_model.dart';

@immutable
class FavoritesState {
  final List<ProductModel> favoriteProducts;

  const FavoritesState({
    this.favoriteProducts = const [],
  });

  Set<int> get favoriteIds => favoriteProducts.map((p) => p.id).toSet();

  bool isFavorite(int productId) => favoriteIds.contains(productId);

  FavoritesState copyWith({
    List<ProductModel>? favoriteProducts,
  }) {
    return FavoritesState(
      favoriteProducts: favoriteProducts ?? this.favoriteProducts,
    );
  }
}
