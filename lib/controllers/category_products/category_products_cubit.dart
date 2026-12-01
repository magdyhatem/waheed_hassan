import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/product_model.dart';
import 'category_products_state.dart';

class CategoryProductsCubit extends Cubit<CategoryProductsState> {
  CategoryProductsCubit({String initialQuery = ''})
      : super(const CategoryProductsState()) {
    loadProducts(initialQuery: initialQuery);
  }

  static const List<ProductModel> _defaultProducts = [
    ProductModel(
      id: 1,
      title: 'بدلة كلاسيكية سوداء',
      subtitle: 'صوف إيطالي فاخر',
      price: '2,450 ج.م',
      rating: '4.9',
      reviews: '(128)',
      image: 'assets/images/black_suit.jpg',
    ),
    ProductModel(
      id: 2,
      title: 'بدلة كلاسيكية كحلي',
      subtitle: 'صوف إيطالي فاخر',
      price: '2,450 ج.م',
      rating: '4.9',
      reviews: '(128)',
      image: 'assets/images/blue_suit.jpg',
    ),
    ProductModel(
      id: 3,
      title: 'بدلة كلاسيكية رصاصي',
      subtitle: 'صوف إيطالي فاخر',
      price: '2,350 ج.م',
      rating: '4.8',
      reviews: '(96)',
      image: 'assets/images/suit.png',
    ),
    ProductModel(
      id: 4,
      title: 'بدلة سهرة ملكية سوداء',
      subtitle: 'توكسيدو فاخر',
      price: '3,200 ج.م',
      rating: '5.0',
      reviews: '(64)',
      image: 'assets/images/black_suit.jpg',
    ),
  ];

  void loadProducts({String initialQuery = ''}) {
    emit(state.copyWith(
      allProducts: _defaultProducts,
      filteredProducts: _applyFilters(
        products: _defaultProducts,
        query: initialQuery,
        subCategory: state.selectedSubCategory,
        maxPrice: state.maxPrice,
      ),
      searchQuery: initialQuery,
    ));
  }

  void searchProducts(String query) {
    emit(state.copyWith(
      searchQuery: query,
      filteredProducts: _applyFilters(
        products: state.allProducts,
        query: query,
        subCategory: state.selectedSubCategory,
        maxPrice: state.maxPrice,
      ),
    ));
  }

  void applyFilter({
    required String subCategory,
    required double maxPrice,
    required String size,
  }) {
    emit(state.copyWith(
      selectedSubCategory: subCategory,
      maxPrice: maxPrice,
      selectedSize: size,
      filteredProducts: _applyFilters(
        products: state.allProducts,
        query: state.searchQuery,
        subCategory: subCategory,
        maxPrice: maxPrice,
      ),
    ));
  }

  List<ProductModel> _applyFilters({
    required List<ProductModel> products,
    required String query,
    required String subCategory,
    required double maxPrice,
  }) {
    final trimmed = query.trim();
    return products.where((product) {
      final matchesQuery = trimmed.isEmpty ||
          product.title.contains(trimmed) ||
          product.subtitle.contains(trimmed);
      final numericPrice =
          int.tryParse(product.price.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
      final matchesPrice = numericPrice <= maxPrice;
      final matchesType = subCategory == 'الكل' ||
          (subCategory == 'سهرة' && product.title.contains('سهرة')) ||
          (subCategory == 'رسمي' && product.title.contains('كلاسيكية')) ||
          (subCategory == 'كاجوال' && !product.title.contains('سهرة'));
      return matchesQuery && matchesPrice && matchesType;
    }).toList();
  }
}
