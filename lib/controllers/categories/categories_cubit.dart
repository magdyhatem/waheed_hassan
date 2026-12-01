import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/category_model.dart';
import 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit() : super(const CategoriesState()) {
    loadCategories();
  }

  void loadCategories() {
    emit(state.copyWith(status: CategoriesStatus.loading));

    const defaultCategories = [
      CategoryModel(icon: 'assets/icons/shirt.svg', title: 'قمصان'),
      CategoryModel(icon: 'assets/icons/suts.svg', title: 'بدلات'),
      CategoryModel(icon: 'assets/icons/shoe.svg', title: 'أحذية'),
      CategoryModel(icon: 'assets/icons/tie.svg', title: 'اكسسوارات'),
      CategoryModel(icon: 'assets/icons/shirt.svg', title: 'بناطيل'),
      CategoryModel(icon: 'assets/icons/suts.svg', title: 'بشوت'),
      CategoryModel(icon: 'assets/icons/suts.svg', title: 'جواكت وبليزرات'),
    ];

    emit(state.copyWith(
      status: CategoriesStatus.success,
      allCategories: defaultCategories,
      filteredCategories: defaultCategories,
    ));
  }

  void searchCategories(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      emit(state.copyWith(
        searchQuery: '',
        filteredCategories: state.allCategories,
      ));
      return;
    }

    final filtered = state.allCategories
        .where((cat) => cat.title.contains(trimmed))
        .toList();

    emit(state.copyWith(
      searchQuery: trimmed,
      filteredCategories: filtered,
    ));
  }
}
