import 'package:flutter/foundation.dart';
import '../../models/category_model.dart';
import '../../models/product_model.dart';

enum HomeStatus { initial, loading, success, error }

@immutable
class HomeState {
  final HomeStatus status;
  final int currentNavIndex;
  final int currentBannerIndex;
  final Set<int> favoriteProductIds;
  final List<CategoryModel> categories;
  final List<ProductModel> products;
  final String? errorMessage;

  const HomeState({
    this.status = HomeStatus.initial,
    this.currentNavIndex = 0,
    this.currentBannerIndex = 0,
    this.favoriteProductIds = const {},
    this.categories = const [],
    this.products = const [],
    this.errorMessage,
  });

  HomeState copyWith({
    HomeStatus? status,
    int? currentNavIndex,
    int? currentBannerIndex,
    Set<int>? favoriteProductIds,
    List<CategoryModel>? categories,
    List<ProductModel>? products,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      currentNavIndex: currentNavIndex ?? this.currentNavIndex,
      currentBannerIndex: currentBannerIndex ?? this.currentBannerIndex,
      favoriteProductIds: favoriteProductIds ?? this.favoriteProductIds,
      categories: categories ?? this.categories,
      products: products ?? this.products,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
