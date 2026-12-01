import 'package:flutter/foundation.dart';
import '../../models/product_model.dart';

@immutable
class CategoryProductsState {
  final List<ProductModel> allProducts;
  final List<ProductModel> filteredProducts;
  final String searchQuery;
  final String selectedSubCategory;
  final double maxPrice;
  final String selectedSize;

  const CategoryProductsState({
    this.allProducts = const [],
    this.filteredProducts = const [],
    this.searchQuery = '',
    this.selectedSubCategory = 'الكل',
    this.maxPrice = 5000,
    this.selectedSize = '50',
  });

  CategoryProductsState copyWith({
    List<ProductModel>? allProducts,
    List<ProductModel>? filteredProducts,
    String? searchQuery,
    String? selectedSubCategory,
    double? maxPrice,
    String? selectedSize,
  }) {
    return CategoryProductsState(
      allProducts: allProducts ?? this.allProducts,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedSubCategory: selectedSubCategory ?? this.selectedSubCategory,
      maxPrice: maxPrice ?? this.maxPrice,
      selectedSize: selectedSize ?? this.selectedSize,
    );
  }
}
