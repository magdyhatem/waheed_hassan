import 'package:flutter/foundation.dart';
import '../../models/category_model.dart';

enum CategoriesStatus { initial, loading, success, error }

@immutable
class CategoriesState {
  final CategoriesStatus status;
  final List<CategoryModel> allCategories;
  final List<CategoryModel> filteredCategories;
  final String searchQuery;
  final String? errorMessage;

  const CategoriesState({
    this.status = CategoriesStatus.initial,
    this.allCategories = const [],
    this.filteredCategories = const [],
    this.searchQuery = '',
    this.errorMessage,
  });

  CategoriesState copyWith({
    CategoriesStatus? status,
    List<CategoryModel>? allCategories,
    List<CategoryModel>? filteredCategories,
    String? searchQuery,
    String? errorMessage,
  }) {
    return CategoriesState(
      status: status ?? this.status,
      allCategories: allCategories ?? this.allCategories,
      filteredCategories: filteredCategories ?? this.filteredCategories,
      searchQuery: searchQuery ?? this.searchQuery,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
